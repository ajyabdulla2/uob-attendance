import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uob_attendance/core/database/app_database.dart';
import 'package:uob_attendance/features/assignments/domain/assignment.dart';
import 'package:uob_attendance/features/attendance/data/attendance_store.dart';
import 'package:uob_attendance/features/attendance/data/lecture_deleter.dart';
import 'package:uob_attendance/features/attendance/domain/attendance_session.dart';
import 'package:uob_attendance/features/attendance/domain/save_plan.dart';

const t1 = 't1@uob.iq';
const course = 'CS301_3-morning';
final theory = Assignment.theory(teacherId: t1, courseId: course, stageId: '3-morning', courseName: 'هياكل');
final today = DateTime(2026, 10, 12, 10, 30);
final day = DateTime.utc(2026, 10, 12);

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  late AppDatabase db;
  late FakeFirebaseFirestore fs;
  late AttendanceStore store;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    fs = FakeFirebaseFirestore();
    store = AttendanceStore(db);
  });
  tearDown(() => db.close());

  Future<AttendanceSession> save(int lectureNo, Map<String, AttendanceStatus> m) async => (await store.save(
        assignment: theory,
        yearId: '2026-2027',
        lockHours: 48,
        date: today,
        lectureNo: lectureNo,
        marks: {for (final e in m.entries) e.key: Mark(e.value)},
        actor: t1,
        now: today,
      ))
          .session;

  LectureDeleter deleter({DateTime? at}) => LectureDeleter(db, fs, clock: () => at ?? today);

  Future<void> putOnServer(AttendanceSession s, Map<String, String> records) async {
    await fs.doc('sessions/${s.id}').set({...s.toMap(), 'counts': {'absent': 1}});
    for (final e in records.entries) {
      await fs.doc('sessions/${s.id}/records/${e.key}').set({'studentId': e.key, 'status': e.value});
    }
  }

  test('an uploaded lecture leaves the server (records, its stats entries) and the phone; others stay', () async {
    final wrong = await save(1, {'1': AttendanceStatus.absent, '2': AttendanceStatus.present});
    final other = await save(2, {'1': AttendanceStatus.late});
    await putOnServer(wrong, {'1': 'absent', '2': 'present'});
    await fs.doc('stats/${course}__1').set({
      'courseId': course,
      'studentId': '1',
      'stageId': '3-morning',
      'lastSessionId': other.id,
      'bySession': {wrong.id: 'absent', other.id: 'late'},
      'departmentId': 'cs',
    });
    await fs.doc('stats/${course}__2').set({
      'courseId': course,
      'studentId': '2',
      'stageId': '3-morning',
      'lastSessionId': other.id,
      'bySession': {other.id: 'absent'},
    });

    final removed = await deleter().delete(wrong, actor: t1);

    expect(removed, 2);
    expect((await fs.doc('sessions/${wrong.id}').get()).exists, isFalse);
    expect((await fs.collection('sessions/${wrong.id}/records').get()).docs, isEmpty);
    final s1 = (await fs.doc('stats/${course}__1').get()).data()!;
    expect(s1['bySession'], {other.id: 'late'});
    expect(s1['lastSessionId'], wrong.id, reason: 'the rules check the teacher\'s right through it');
    expect(s1['departmentId'], 'cs');
    expect((await fs.doc('stats/${course}__2').get()).data()!['bySession'], {other.id: 'absent'});

    final audit = (await fs.collection('auditLog').get()).docs.single.data();
    expect(audit['action'], 'session.delete');
    expect(audit['actor'], t1);
    expect(audit['targetPath'], 'sessions/${wrong.id}');
    expect((audit['before'] as Map)['records'], 2);

    expect(await store.session(wrong.id), isNull);
    expect(await store.marksOf(wrong.id), isEmpty);
    expect(await db.hasPendingWritesFor(wrong.id), isFalse, reason: 'its queued save must not bring it back');
    expect(await store.session(other.id), isNotNull);
    expect(await db.hasPendingWritesFor(other.id), isTrue);
  });

  test('a lecture never uploaded is only removed from the phone', () async {
    final wrong = await save(1, {'1': AttendanceStatus.absent});
    expect(await deleter().delete(wrong, actor: t1), 0);
    expect(await store.session(wrong.id), isNull);
    expect(await db.watchPendingCount().first, 0);
    expect((await fs.collection('auditLog').get()).docs, isEmpty);
  });

  test('a locked lecture is refused and nothing changes', () async {
    final wrong = await save(1, {'1': AttendanceStatus.absent});
    await putOnServer(wrong, {'1': 'absent'});
    final late = wrong.lockAt.add(const Duration(minutes: 1));
    await expectLater(
      deleter(at: late).delete(wrong, actor: t1),
      throwsA(isA<LectureDeleteRefused>()),
    );
    expect((await fs.doc('sessions/${wrong.id}').get()).exists, isTrue);
    expect(await store.session(wrong.id), isNotNull);
  });

  test('queued saves of a lecture are matched exactly (`_` in IDs is a LIKE wildcard)', () async {
    final a = await save(1, {'1': AttendanceStatus.absent});
    final b = await save(2, {'1': AttendanceStatus.absent});
    await db.deleteWritesOfSession(a.id);
    expect(await db.hasPendingWritesFor(a.id), isFalse);
    expect(await db.hasPendingWritesFor(b.id), isTrue);
  });
}
