import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uob_attendance/core/database/app_database.dart';
import 'package:uob_attendance/core/domain/stage_ref.dart';
import 'package:uob_attendance/core/firebase/doc_ids.dart';
import 'package:uob_attendance/features/academic/domain/academic_year.dart';
import 'package:uob_attendance/features/assignments/domain/assignment.dart';
import 'package:uob_attendance/features/attendance/domain/attendance_session.dart';
import 'package:uob_attendance/features/auth/domain/app_user.dart';
import 'package:uob_attendance/features/courses/domain/course.dart';
import 'package:uob_attendance/features/students/domain/student.dart';

import '../helpers/pump_app.dart';

const teacherEmail = 'teacher@uobasrah.edu.iq';
const teacher = AppUser(email: teacherEmail, name: 'أحمد', teachingStages: ['1-morning']);
const stage = StageRef(1, Shift.morning);

final course = Course(code: 'CS101', name: 'البرمجة', stage: stage, semester: 1, units: 3, hasPractical: false);
final assignment = Assignment.theory(
  teacherId: teacherEmail,
  courseId: course.id,
  stageId: stage.id,
  courseName: course.name,
);
final students = [
  Student(universityId: '1001', fullName: 'أحمد علي حسن جاسم', stage: stage),
  Student(universityId: '1002', fullName: 'بشرى كاظم عبد الله محمد', stage: stage),
  Student(universityId: '1003', fullName: 'زينب حيدر سالم كريم', stage: stage),
];

/// Firestore as the department set it up: an active year, one course with
/// three students, and the teacher's assignment.
Future<FakeFirebaseFirestore> seededFirestore() async {
  final fs = FakeFirebaseFirestore();
  const year = AcademicYear(id: '2026-2027', semester: 1, active: true);
  await fs.doc('academicYears/${year.id}').set(year.toMap());
  await fs.doc('courses/${course.id}').set(course.toMap());
  for (final s in students) {
    await fs.doc('students/${s.id}').set(s.toMap());
  }
  await fs.doc('assignments/${assignment.id}').set(assignment.toMap());
  return fs;
}

DateTime today() {
  final now = DateTime.now();
  return DateTime.utc(now.year, now.month, now.day);
}

Future<({FakeFirebaseFirestore fs, AppDatabase db})> openAsTeacher(WidgetTester tester) async {
  final fs = await seededFirestore();
  final db = AppDatabase(NativeDatabase.memory());
  await pumpApp(
    tester,
    user: MockUser(email: teacherEmail, isEmailVerified: true),
    profile: teacher,
    firestore: fs,
    localDb: db,
  );
  // The first sync downloads the teacher's classes.
  await tester.pumpAndSettle();
  return (fs: fs, db: db);
}

Finder studentTile(Student s) => find.byKey(Key('record.student.${s.id}'));

void main() {
  // Every test opens its own in-memory database.
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  testWidgets('a teacher records a lecture offline-first and it reaches Firestore with stats', (tester) async {
    final env = await openAsTeacher(tester);
    expect(find.byKey(const Key('sync.card')), findsOneWidget);
    await tester.tap(find.byKey(Key('home.class.${assignment.id}')));
    await tester.pumpAndSettle();

    // Everyone starts present.
    expect(find.text('المحاضرة 1'), findsOneWidget);
    for (final s in students) {
      expect(studentTile(s), findsOneWidget);
    }
    expect(find.text('حاضر 3'), findsOneWidget);

    // The whole class at once, both ways.
    await tester.tap(find.byKey(const Key('record.allAbsent')));
    await tester.pump();
    expect(find.text('غائب 3'), findsOneWidget);
    await tester.tap(find.byKey(const Key('record.allPresent')));
    await tester.pump();
    expect(find.text('حاضر 3'), findsOneWidget);
    // The explanations open from «ⓘ».
    await tester.tap(find.byKey(const Key('record.info')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('record.help')), findsOneWidget);
    expect(find.textContaining('اضغط على الطالب للتبديل'), findsOneWidget);
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    // Tap → absent; long press → late with a note.
    await tester.tap(studentTile(students[1]));
    await tester.pump();
    // Each row shows its place in the register.
    expect(find.descendant(of: studentTile(students[0]), matching: find.text('1')), findsOneWidget);
    // A finger landing on a row (to scroll) marks it without changing it.
    final gesture = await tester.startGesture(tester.getCenter(studentTile(students[2])));
    await tester.pump();
    expect(find.descendant(of: studentTile(students[2]), matching: find.byKey(const Key('record.lastTapped'))), findsOneWidget);
    await gesture.moveBy(const Offset(0, -40));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('حاضر 2'), findsOneWidget, reason: 'dragging changes no status');
    await tester.tap(studentTile(students[1]));
    await tester.pump();
    await tester.tap(studentTile(students[1]));
    await tester.pump();
    // The last tapped student stays highlighted (where the call reached).
    expect(find.descendant(of: studentTile(students[1]), matching: find.byKey(const Key('record.lastTapped'))), findsOneWidget);
    await tester.longPress(studentTile(students[2]));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('mark.late')));
    await tester.enterText(find.byKey(const Key('mark.note')), 'تأخر بسبب الزحام');
    await tester.tap(find.byKey(const Key('mark.done')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('record.lastTapped')), findsOneWidget);
    expect(find.descendant(of: studentTile(students[2]), matching: find.byKey(const Key('record.lastTapped'))), findsOneWidget);
    expect(find.text('حاضر 1'), findsOneWidget);
    expect(find.text('غائب 1'), findsOneWidget);
    expect(find.text('متأخر 1'), findsOneWidget);

    // Saving first lists the absentees only; «رجوع للتعديل» saves nothing.
    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('record.confirm')), findsOneWidget);
    expect(find.text('الغائبون (1)'), findsOneWidget);
    expect(find.byKey(Key('record.confirm.${students[1].id}')), findsOneWidget);
    expect(find.byKey(Key('record.confirm.${students[0].id}')), findsNothing);
    expect(find.byKey(Key('record.confirm.${students[2].id}')), findsNothing);
    await tester.tap(find.byKey(const Key('record.confirm.back')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('record.confirm')), findsNothing);
    expect(await env.db.oldestPendingAt(), isNull);
    expect(find.text('غائب 1'), findsOneWidget);

    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('record.confirm.save')));
    await tester.pumpAndSettle();
    expect(find.text('حُفظ على الهاتف، ويُرفع تلقائياً عند توفّر الاتصال.'), findsOneWidget);

    // The save triggered an upload.
    final sid = DocIds.session(
      courseId: course.id,
      type: 'theory',
      target: DocIds.allSections,
      date: today(),
      lectureNo: 1,
    );
    final session = (await env.fs.doc('sessions/$sid').get()).data()!;
    expect(session['counts'], {'present': 1, 'absent': 1, 'late': 1, 'excused': 0});
    expect(session['openedBy'], teacherEmail);
    final records = await env.fs.collection('sessions/$sid/records').get();
    expect(records.docs, hasLength(3));
    expect((await env.fs.doc('sessions/$sid/records/1003').get()).data()!['note'], 'تأخر بسبب الزحام');
    expect((await env.fs.doc('stats/${course.id}__1002').get()).data()!['bySession'], {sid: 'absent'});
    expect((await env.fs.doc('stats/${course.id}__1003').get()).data()!['bySession'], {sid: 'late'});
    expect((await env.fs.doc('stats/${course.id}__1001').get()).exists, isFalse);
    expect(await env.db.oldestPendingAt(), isNull);
    // «متابعة التدريسيين»: the upload is recorded for the super admin.
    await tester.pump();
    expect((await env.fs.doc('presence/$teacherEmail').get()).data()!['lastUploadAt'], isNotNull);

    // Saving again without changes queues nothing.
    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    expect(find.text('لا تغييرات منذ آخر حفظ.'), findsOneWidget);

    // The register shows the lecture and the absence.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('كل السجلات مرفوعة'), findsOneWidget);
    await tester.tap(find.byKey(Key('home.register.${assignment.id}')));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('register.session.$sid')), findsOneWidget);
    expect(find.text(students[1].fullName), findsOneWidget);
    // 3 units × 15 weeks = 45 lectures: the one absence is 2.2% (the late
    // student stays at 0%); fetched stats/leaves are merged with this phone.
    expect(find.text('2.2%'), findsOneWidget);
    expect(find.text('0.0%'), findsNWidgets(2));

    await unmountApp(tester);
  });

  testWidgets('«لا تُحتسب هذه المحاضرة»: nobody\'s absence in it counts; it can be counted again', (tester) async {
    final env = await openAsTeacher(tester);
    await tester.tap(find.byKey(Key('home.class.${assignment.id}')));
    await tester.pumpAndSettle();
    // Nobody came: all absent, and the lecture is not counted.
    for (final s in students) {
      await tester.tap(studentTile(s));
    }
    await tester.pump();
    await tester.tap(find.byKey(const Key('record.exclude')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('record.confirm.excluded')), findsOneWidget);
    await tester.tap(find.byKey(const Key('record.confirm.save')));
    await tester.pumpAndSettle();

    final sid = DocIds.session(courseId: course.id, type: 'theory', target: DocIds.allSections, date: today(), lectureNo: 1);
    expect((await env.fs.doc('sessions/$sid').get()).data()!['excluded'], isTrue);
    for (final s in students) {
      expect((await env.fs.doc('sessions/$sid/records/${s.id}').get()).data()!['status'], 'absent');
      expect((await env.fs.doc('stats/${course.id}__${s.id}').get()).data()!['bySession'],
          {sid: AttendanceSession.excludedValue});
    }

    // The register marks the lecture and nobody has an absence or a percentage.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('home.register.${assignment.id}')));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('register.excluded.$sid')), findsOneWidget);
    expect(find.text('0.0%'), findsNWidgets(3));

    // Counted again: the real statuses come back.
    await tester.tap(find.byKey(Key('register.session.$sid')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('record.exclude')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('record.confirm.save')));
    await tester.pumpAndSettle();
    expect((await env.fs.doc('sessions/$sid').get()).data()!['excluded'], isFalse);
    expect((await env.fs.doc('stats/${course.id}__1001').get()).data()!['bySession'], {sid: 'absent'});
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('register.excluded.$sid')), findsNothing);
    expect(find.text('2.2%'), findsNWidgets(3));

    await unmountApp(tester);
  });

  testWidgets('a lecture recorded by mistake is deleted from the phone and the server', (tester) async {
    final env = await openAsTeacher(tester);
    await tester.tap(find.byKey(Key('home.class.${assignment.id}')));
    await tester.pumpAndSettle();
    // Nothing saved yet: nothing to delete.
    expect(find.byKey(const Key('record.delete')), findsNothing);

    await tester.tap(studentTile(students[0]));
    await tester.pump();
    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('record.confirm.save')));
    await tester.pumpAndSettle();
    final sid = DocIds.session(courseId: course.id, type: 'theory', target: DocIds.allSections, date: today(), lectureNo: 1);
    expect((await env.fs.doc('sessions/$sid').get()).exists, isTrue);
    expect((await env.fs.doc('stats/${course.id}__1001').get()).data()!['bySession'], {sid: 'absent'});

    // Cancelling keeps it.
    await tester.tap(find.byKey(const Key('record.delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'إلغاء'));
    await tester.pumpAndSettle();
    expect((await env.fs.doc('sessions/$sid').get()).exists, isTrue);

    await tester.tap(find.byKey(const Key('record.delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'حذف'));
    await tester.pumpAndSettle();
    expect(find.text('حُذفت المحاضرة.'), findsOneWidget);
    expect((await env.fs.doc('sessions/$sid').get()).exists, isFalse);
    expect((await env.fs.collection('sessions/$sid/records').get()).docs, isEmpty);
    expect((await env.fs.doc('stats/${course.id}__1001').get()).data()!['bySession'], isEmpty);
    expect(await env.db.sessionById(sid), isNull);
    expect(await env.db.hasPendingWritesFor(sid), isFalse);
    // The screen is back on an empty lecture 1, everyone present.
    expect(find.byKey(const Key('record.delete')), findsNothing);
    expect(find.text('غائب 0'), findsOneWidget);

    await unmountApp(tester);
  });

  testWidgets('leaving with unsaved marks asks first; a second lecture gets the next number', (tester) async {
    final env = await openAsTeacher(tester);
    await tester.tap(find.byKey(Key('home.class.${assignment.id}')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    expect(find.text('لا يوجد غائب في هذه المحاضرة.'), findsOneWidget);
    await tester.tap(find.byKey(const Key('record.confirm.save')));
    await tester.pumpAndSettle();

    // A second lecture the same day.
    await tester.tap(find.byKey(const Key('record.newLecture')));
    await tester.pumpAndSettle();
    expect(find.text('المحاضرة 1'), findsOneWidget);
    await tester.tap(studentTile(students[0]));
    await tester.pump();

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('تجاهل التغييرات؟'), findsOneWidget);
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(studentTile(students[0]), findsOneWidget);

    await tester.tap(find.byKey(const Key('record.save')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('record.confirm.save')));
    await tester.pumpAndSettle();
    expect(find.text('المحاضرة 2'), findsOneWidget);
    final second = await env.fs.collection('sessions').where('lectureNo', isEqualTo: 2).get();
    expect(second.docs.single.data()['counts'], {'present': 2, 'absent': 1, 'late': 0, 'excused': 0});

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('تجاهل التغييرات؟'), findsNothing);
    expect(find.byKey(const Key('sync.card')), findsOneWidget);

    await unmountApp(tester);
  });

  testWidgets('a lecture past its lock window opens read-only from the register', (tester) async {
    final fs = await seededFirestore();
    final old = today().subtract(const Duration(days: 10));
    final session = AttendanceSession(
      courseId: course.id,
      stageId: stage.id,
      yearId: '2026-2027',
      type: AssignmentType.theory,
      target: DocIds.allSections,
      date: old,
      lectureNo: 1,
      openedBy: 'other@uobasrah.edu.iq',
      lockAt: AttendanceSession.lockAtFor(old, 48),
      counts: const {AttendanceStatus.present: 2, AttendanceStatus.absent: 1},
    );
    await fs.doc('sessions/${session.id}').set({...session.toMap(), 'updatedAt': DateTime.now()});
    for (final s in students) {
      await fs.doc('sessions/${session.id}/records/${s.id}').set(AttendanceRecord(
        studentId: s.id,
        status: s.id == '1003' ? AttendanceStatus.absent : AttendanceStatus.present,
        updatedBy: 'other@uobasrah.edu.iq',
      ).toMap());
    }
    final db = AppDatabase(NativeDatabase.memory());
    await pumpApp(
      tester,
      user: MockUser(email: teacherEmail, isEmailVerified: true),
      profile: teacher,
      firestore: fs,
      localDb: db,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(Key('home.register.${assignment.id}')));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('register.session.${session.id}')), findsOneWidget);

    // The student's page: the absence with its date and lecture.
    await tester.tap(find.text(students[2].fullName));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('student.summary')), findsOneWidget);
    expect(find.byKey(Key('student.entry.${session.id}')), findsOneWidget);
    expect(find.textContaining('المحاضرة 1 · نظري · غائب'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(Key('register.session.${session.id}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('record.locked')), findsOneWidget);
    expect(find.byKey(const Key('record.save')), findsNothing);
    expect(find.text('غائب 1'), findsOneWidget);

    // Tapping no longer toggles: it asks the stage manager for a change.
    await tester.tap(studentTile(students[2]));
    await tester.pumpAndSettle();
    expect(find.text('طلب تعديل'), findsOneWidget);
    expect(find.byKey(const Key('request.absent')), findsNothing, reason: 'already absent');
    expect(tester.widget<FilledButton>(find.byKey(const Key('request.send'))).onPressed, isNull,
        reason: 'a reason is required');
    await tester.enterText(find.byKey(const Key('request.reason')), 'حضر متأخراً بعد التسجيل');
    await tester.pump();
    await tester.tap(find.byKey(const Key('request.send')));
    await tester.pumpAndSettle();
    expect(find.text('غائب 1'), findsOneWidget, reason: 'nothing changes until approved');
    final request = (await fs.collection('editRequests').get()).docs.single.data();
    expect(request['sessionId'], session.id);
    expect(request['studentId'], '1003');
    expect(request['requestedStatus'], 'present');
    expect(request['currentStatus'], 'absent');
    expect(request['status'], 'pending');
    expect(request['requestedBy'], teacherEmail);
    expect(find.textContaining('طلب تعديل بانتظار الموافقة'), findsOneWidget);

    await unmountApp(tester);
  });

  testWidgets('a save the server refused is listed and can be removed from the phone', (tester) async {
    final fs = await seededFirestore();
    final db = AppDatabase(NativeDatabase.memory());
    final sid = '${course.id}__theory__all__20260101__1';
    await db.enqueue('$sid#1', [
      (op: OutboxOp.merge, path: 'sessions/$sid/records/1001', data: {'status': 'absent'}),
    ], now: DateTime.now());
    await db.rejectBatch('$sid#1', 'permission-denied');
    await pumpApp(
      tester,
      user: MockUser(email: teacherEmail, isEmailVerified: true),
      profile: teacher,
      firestore: fs,
      localDb: db,
    );
    await tester.pumpAndSettle();

    expect(find.text('رفض الخادم 1 عملية حفظ'), findsOneWidget);
    await tester.tap(find.byKey(const Key('sync.rejected')));
    await tester.pumpAndSettle();
    expect(find.textContaining('رفض الخادم الحفظ. اضغط «إعادة المحاولة»'), findsOneWidget);
    await tester.tap(find.text('حذف من الهاتف').first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'حذف من الهاتف'));
    await tester.pumpAndSettle();
    expect(await db.oldestPendingAt(), isNull);
    expect(find.text('كل السجلات مرفوعة'), findsWidgets);

    await unmountApp(tester);
  });
  testWidgets('theory and each practical group are separate boxes with their own buttons', (tester) async {
    final fs = await seededFirestore();
    final practical = Assignment.practical(
      teacherId: teacherEmail,
      courseId: course.id,
      stageId: stage.id,
      groupName: 'A',
      courseName: course.name,
    );
    await fs.doc('courses/${course.id}').update({'hasPractical': true});
    await fs.doc('groups/${practical.groupId}').set({
      'courseId': course.id,
      'stageId': stage.id,
      'name': 'A',
      'studentIds': [for (final s in students) s.id],
    });
    await fs.doc('assignments/${practical.id}').set(practical.toMap());
    await pumpApp(
      tester,
      user: MockUser(email: teacherEmail, isEmailVerified: true),
      profile: teacher,
      firestore: fs,
      localDb: AppDatabase(NativeDatabase.memory()),
    );
    await tester.pumpAndSettle();

    // One course card, two boxes: theory first, then group A.
    final card = find.byKey(Key('home.course.${course.id}'));
    expect(card, findsOneWidget);
    final theoryBox = find.byKey(Key('home.tile.${assignment.id}'));
    final groupBox = find.byKey(Key('home.tile.${practical.id}'));
    expect(find.descendant(of: theoryBox, matching: find.text('نظري')), findsOneWidget);
    expect(find.descendant(of: groupBox, matching: find.text('عملي')), findsOneWidget);
    expect(find.descendant(of: groupBox, matching: find.text('مجموعة A')), findsOneWidget);
    expect(tester.getTopLeft(theoryBox).dy, lessThan(tester.getTopLeft(groupBox).dy));
    for (final a in [assignment, practical]) {
      final box = find.byKey(Key('home.tile.${a.id}'));
      expect(find.descendant(of: box, matching: find.byKey(Key('home.class.${a.id}'))), findsOneWidget);
      expect(find.descendant(of: box, matching: find.byKey(Key('home.register.${a.id}'))), findsOneWidget);
    }

    // Tapping the group's box (not its buttons) records that group.
    await tester.tap(find.descendant(of: groupBox, matching: find.text('مجموعة A')));
    await tester.pumpAndSettle();
    expect(find.text('المحاضرة 1'), findsOneWidget);
    expect(find.textContaining('مجموعة A'), findsWidgets);
    await unmountApp(tester);
  });

  testWidgets('several practical groups share one «عملي» box that lists them', (tester) async {
    final fs = await seededFirestore();
    await fs.doc('courses/${course.id}').update({'hasPractical': true});
    final groups = [
      for (final name in ['A', 'B', 'C'])
        Assignment.practical(
          teacherId: teacherEmail,
          courseId: course.id,
          stageId: stage.id,
          groupName: name,
          courseName: course.name,
        ),
    ];
    for (final g in groups) {
      await fs.doc('groups/${g.groupId}').set({
        'courseId': course.id,
        'stageId': stage.id,
        'name': g.target,
        'studentIds': [for (final s in students) s.id],
      });
      await fs.doc('assignments/${g.id}').set(g.toMap());
    }
    await pumpApp(
      tester,
      user: MockUser(email: teacherEmail, isEmailVerified: true),
      profile: teacher,
      firestore: fs,
      localDb: AppDatabase(NativeDatabase.memory()),
    );
    await tester.pumpAndSettle();

    final box = find.byKey(Key('home.groups.${course.id}'));
    expect(box, findsOneWidget);
    expect(find.descendant(of: box, matching: find.text('المجاميع: A، B، C')), findsOneWidget);
    for (final g in groups) {
      expect(find.byKey(Key('home.tile.${g.id}')), findsNothing);
    }
    expect(find.byKey(Key('home.tile.${assignment.id}')), findsOneWidget);

    await tester.tap(box);
    await tester.pumpAndSettle();
    final sheet = find.byKey(const Key('home.groupsSheet'));
    for (final g in groups) {
      expect(find.descendant(of: sheet, matching: find.byKey(Key('home.class.${g.id}'))), findsOneWidget);
    }
    // Picking a group closes the list and records that group.
    await tester.tap(find.byKey(Key('home.class.${groups[1].id}')));
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    expect(find.text('المحاضرة 1'), findsOneWidget);
    expect(find.textContaining('مجموعة B'), findsWidgets);
    await unmountApp(tester);
  });
}
