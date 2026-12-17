import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/domain/stage_ref.dart';
import '../../../core/firebase/collections.dart';
import '../../../core/firebase/doc_ids.dart';
import '../../audit/domain/audit_entry.dart';
import '../../students/domain/student.dart';
import '../domain/course.dart';
import '../domain/group_distribution.dart';
import '../domain/practical_group.dart';

class CoursesRepository {
  CoursesRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _courses => _db.collection(Col.courses);
  CollectionReference<Map<String, dynamic>> get _groups => _db.collection(Col.groups);

  Future<Map<String, Course>> fetchAll() async {
    final snap = await _courses.get();
    return {for (final d in snap.docs) d.id: Course.fromMap(d.id, d.data())};
  }

  /// Adds [course] (طلب القسم: إضافة مادة بعد الاستيراد) — and with
  /// [bothShifts] the same course for the other study, the way the import's
  /// «كلاهما» does. A code that already exists in a stage is refused with
  /// [CourseExists] rather than overwritten; nothing is written then.
  Future<void> add(Course course, {required String actor, bool bothShifts = false}) async {
    final all = [
      course,
      if (bothShifts)
        Course(
          code: course.code,
          name: course.name,
          stage: StageRef(course.stage.level, course.stage.shift == Shift.morning ? Shift.evening : Shift.morning),
          semester: course.semester,
          units: course.units,
          hasPractical: course.hasPractical,
        ),
    ];
    await _db.runTransaction((tx) async {
      for (final c in all) {
        final snap = await tx.get(_courses.doc(c.id));
        if (snap.exists) throw CourseExists(Course.fromMap(snap.id, snap.data()!));
      }
      for (final c in all) {
        tx.set(_courses.doc(c.id), {
          ...c.toMap(),
          'createdAt': FieldValue.serverTimestamp(),
          'createdBy': actor,
        });
        tx.set(_db.collection(Col.auditLog).doc(), _audit(actor, 'course.create', c, after: c.toMap()));
      }
    });
  }

  /// Saves the editable fields of [after] (name, units, semester, practical;
  /// the code and stage are the document's key — «تصحيح البيانات» changes
  /// them). The course name copied onto its assignments follows, in a
  /// second, best-effort batch: an assignment whose teacher account is gone
  /// fails the rules, and that must not undo the course itself.
  Future<void> update(Course before, Course after, {required String actor}) async {
    assert(before.id == after.id);
    final batch = _db.batch()
      ..set(_courses.doc(after.id), {
        'name': after.name,
        'units': after.units,
        'semester': after.semester,
        'hasPractical': after.hasPractical,
        'updatedAt': FieldValue.serverTimestamp(),
        'updatedBy': actor,
      }, SetOptions(merge: true))
      ..set(_db.collection(Col.auditLog).doc(),
          _audit(actor, 'course.update', after, before: before.toMap(), after: after.toMap()));
    await batch.commit();
    if (before.name == after.name) return;
    try {
      final assignments = await _db
          .collection(Col.assignments)
          .where('stageId', isEqualTo: after.stageId)
          .where('courseId', isEqualTo: after.id)
          .get();
      if (assignments.docs.isEmpty) return;
      final names = _db.batch();
      for (final a in assignments.docs) {
        names.update(a.reference, {'courseName': after.name});
      }
      await names.commit();
    } on Object {
      // Display copy only; the course document holds the name.
    }
  }

  static Map<String, Object?> _audit(String actor, String action, Course c,
          {Map<String, Object?>? before, Map<String, Object?>? after}) =>
      {
        ...AuditEntry(
          actor: actor,
          action: action,
          targetPath: '${Col.courses}/${c.id}',
          stageId: c.stageId,
          before: before,
          after: after,
        ).toMap(),
        'at': FieldValue.serverTimestamp(),
      };

  Stream<List<Course>> watchStage(String stageId) =>
      _courses.where('stageId', isEqualTo: stageId).snapshots().map((snap) {
        final list = [for (final d in snap.docs) Course.fromMap(d.id, d.data())];
        return list..sort((a, b) => a.code.compareTo(b.code));
      });

  /// Groups of one course. The `stageId` filter is required: security rules
  /// authorize stage managers and teachers by stage, and Firestore rejects a
  /// query whose filters cannot prove the rule.
  Stream<List<PracticalGroup>> watchGroups({required String courseId, required String stageId}) =>
      _groupsOf(courseId, stageId).snapshots().map((snap) {
        final list = [for (final d in snap.docs) PracticalGroup.fromMap(d.id, d.data())];
        return list..sort((a, b) => a.name.length != b.name.length
            ? a.name.length.compareTo(b.name.length)
            : a.name.compareTo(b.name));
      });

  /// Creates (or re-fills) groups A, B, … for [course], distributing the
  /// attending [students] alphabetically and evenly — over the whole stage,
  /// or with [bySection] [groupCount] groups in every section (أ: A, B, C —
  /// ب: D, E, F; see [distributeBySection]). Groups beyond the new ones are
  /// deleted together with their assignments. Returns the teacher IDs whose
  /// practical assignments were removed.
  Future<Set<String>> distributeGroups({
    required Course course,
    required Iterable<Student> students,
    required int groupCount,
    required String actor,
    bool bySection = false,
  }) async {
    final List<SectionGroup> distribution = bySection
        ? distributeBySection(students, groupCount)
        : [
            for (final (i, members) in distributeAlphabetically(students, groupCount).indexed)
              (name: PracticalGroup.nameFor(i), section: '', members: members),
          ];
    final existing = await _groupsOf(course.id, course.stageId).get();
    final keepIds = <String>{};
    final batch = _db.batch();

    for (final d in distribution) {
      final group = PracticalGroup(
        courseId: course.id,
        stageId: course.stageId,
        name: d.name,
        section: d.section,
        studentIds: [for (final s in d.members) s.id],
      );
      keepIds.add(group.id);
      batch.set(_groups.doc(group.id), {
        ...group.toMap(),
        'updatedAt': FieldValue.serverTimestamp(),
        'updatedBy': actor,
      });
    }

    final removedTeachers = <String>{};
    for (final doc in existing.docs.where((d) => !keepIds.contains(d.id))) {
      final name = PracticalGroup.fromMap(doc.id, doc.data()).name;
      final assignments = await _db
          .collection(Col.assignments)
          .where('stageId', isEqualTo: course.stageId)
          .where('courseId', isEqualTo: course.id)
          .where('target', isEqualTo: name)
          .get();
      for (final a in assignments.docs) {
        if (a.data()['type'] != 'practical') continue;
        removedTeachers.add('${a.data()['teacherId']}');
        batch.delete(a.reference);
      }
      batch.delete(doc.reference);
    }

    await batch.commit();
    return removedTeachers;
  }

  /// Live groups of every course of a stage, by course ID.
  Stream<Map<String, List<PracticalGroup>>> watchStageGroups(String stageId) =>
      _groups.where('stageId', isEqualTo: stageId).snapshots().map((snap) {
        final byCourse = <String, List<PracticalGroup>>{};
        for (final d in snap.docs) {
          final g = PracticalGroup.fromMap(d.id, d.data());
          (byCourse[g.courseId] ??= []).add(g);
        }
        for (final list in byCourse.values) {
          list.sort((a, b) => a.name.length != b.name.length ? a.name.length.compareTo(b.name.length) : a.name.compareTo(b.name));
        }
        return byCourse;
      });

  /// Groups of every course of a stage, by course ID (the `stageId` filter is
  /// what the rules check for a stage manager).
  Future<Map<String, List<PracticalGroup>>> fetchStageGroups(String stageId) async {
    final snap = await _groups.where('stageId', isEqualTo: stageId).get();
    final byCourse = <String, List<PracticalGroup>>{};
    for (final d in snap.docs) {
      final g = PracticalGroup.fromMap(d.id, d.data());
      (byCourse[g.courseId] ??= []).add(g);
    }
    return byCourse;
  }

  /// Moves [studentIds] into group [toGroup], taking them out of whichever
  /// of [groups] holds them (also adds students who had no group). [groups]
  /// may hold several courses' groups — each course with a group named
  /// [toGroup] — to repeat the same move in every one of them. Group sizes
  /// may differ afterwards. One batch, so a student is never in two groups;
  /// array operations keep concurrent edits of other members.
  Future<void> moveStudents({
    required List<PracticalGroup> groups,
    required Set<String> studentIds,
    required String toGroup,
    required String actor,
  }) async {
    if (studentIds.isEmpty) return;
    final ids = studentIds.toList();
    final stamp = {'updatedAt': FieldValue.serverTimestamp(), 'updatedBy': actor};
    final batch = _db.batch();
    for (final g in groups) {
      if (g.name == toGroup) {
        batch.update(_groups.doc(g.id), {'studentIds': FieldValue.arrayUnion(ids), ...stamp});
      } else if (g.studentIds.any(studentIds.contains)) {
        batch.update(_groups.doc(g.id), {'studentIds': FieldValue.arrayRemove(ids), ...stamp});
      }
    }
    await batch.commit();
  }

  /// Adds an empty group after the existing ones (A, B → C); fill it by
  /// moving students. Returns its name.
  Future<String> addGroup({
    required Course course,
    required List<PracticalGroup> groups,
    required String actor,
  }) async {
    final taken = {for (final g in groups) g.name};
    var i = 0;
    while (taken.contains(PracticalGroup.nameFor(i))) {
      i++;
    }
    final group = PracticalGroup(courseId: course.id, stageId: course.stageId, name: PracticalGroup.nameFor(i));
    await _groups.doc(group.id).set({
      ...group.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
      'updatedBy': actor,
    });
    return group.name;
  }

  Query<Map<String, dynamic>> _groupsOf(String courseId, String stageId) => _groups
      .where('stageId', isEqualTo: stageId)
      .where('courseId', isEqualTo: courseId);

  /// The group ID a practical assignment refers to.
  static String groupIdOf(String courseId, String groupName) => DocIds.group(courseId, groupName);
}

/// [CoursesRepository.add] found the code already in that stage.
final class CourseExists implements Exception {
  const CourseExists(this.existing);

  final Course existing;
}
