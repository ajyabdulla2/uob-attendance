import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uob_attendance/core/domain/stage_ref.dart';
import 'package:uob_attendance/features/auth/domain/app_user.dart';
import 'package:uob_attendance/features/courses/domain/course.dart';
import 'package:uob_attendance/features/students/data/students_repository.dart';
import 'package:uob_attendance/features/students/domain/student.dart';

import '../helpers/pump_app.dart';

void main() {
  const stage = StageRef(2, Shift.morning);
  const sm = 'sm@uobasrah.edu.iq';
  final course = Course(code: 'CS201', name: 'قواعد البيانات', stage: stage, semester: 1, units: 3, hasPractical: true);

  Future<FakeFirebaseFirestore> seed() async {
    final db = FakeFirebaseFirestore();
    await db.doc('courses/${course.id}').set(course.toMap());
    for (final name in ['A', 'B']) {
      await db.doc('groups/${course.id}__$name').set({
        'courseId': course.id,
        'stageId': stage.id,
        'name': name,
        'studentIds': <String>[],
      });
    }
    await db.doc('students/100').set(Student(universityId: '100', fullName: 'علي حسن كريم جاسم', stage: stage, section: 'أ').toMap());
    await db.doc('students/900').set(Student(universityId: '900', fullName: 'سارة علي كاظم حسن', stage: const StageRef(4, Shift.evening)).toMap());
    return db;
  }

  testWidgets('a stage manager adds a transferred student into a practical group', (tester) async {
    final env = await pumpApp(
      tester,
      firestore: await seed(),
      user: MockUser(email: sm, isEmailVerified: true),
      profile: AppUser(email: sm, name: 'مسؤول', roles: const {UserRole.stageManager}, stageScopes: [stage.id]),
    );
    final tile = find.byKey(const Key('home.students'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('students.row.100')), findsOneWidget);
    expect(find.byKey(const Key('students.row.900')), findsNothing, reason: 'another stage');

    await tester.tap(find.byKey(const Key('students.add')));
    await tester.pumpAndSettle();
    // The same university ID is refused.
    await tester.enterText(find.byKey(const Key('student.id')), '١٠٠');
    await tester.enterText(find.byKey(const Key('student.name')), 'طالب مكرر');
    await tester.tap(find.byKey(const Key('student.save')));
    await tester.pumpAndSettle();
    expect(find.textContaining('علي حسن كريم جاسم'), findsWidgets);
    expect(find.byKey(const Key('student.error')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('student.id')), '205');
    await tester.enterText(find.byKey(const Key('student.name')), 'زينب صالح مهدي حسن');
    await tester.tap(find.byKey(ValueKey('student.groups.${course.id}.null')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('مجموعة B (0)').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('student.save')));
    await tester.pumpAndSettle();

    final saved = (await env.db.doc('students/205').get()).data()!;
    expect(saved['fullName'], 'زينب صالح مهدي حسن');
    expect(saved['stageId'], stage.id);
    expect(saved['status'], 'transferredIn', reason: 'joined after the import');
    expect((await env.db.doc('groups/${course.id}__B').get()).data()!['studentIds'], ['205']);
    expect((await env.db.doc('groups/${course.id}__A').get()).data()!['studentIds'], isEmpty);
    final audit = (await env.db.collection('auditLog').get()).docs.single.data();
    expect(audit['action'], 'student.create');
    expect(find.byKey(const Key('students.row.205')), findsOneWidget);

    // Editing: the status changes, the ID stays.
    await tester.tap(find.byKey(const Key('students.row.205')));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byKey(const Key('student.id'))).enabled, isFalse);
    await tester.tap(find.byKey(const Key('student.status')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('منسحب').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('student.save')));
    await tester.pumpAndSettle();
    expect((await env.db.doc('students/205').get()).data()!['status'], 'withdrawn');
  });

  test('an admin cannot add an ID used in another stage', () async {
    final db = await seed();
    final repo = StudentsRepository(db);
    await expectLater(
      repo.add(Student(universityId: '900', fullName: 'آخر', stage: stage), actor: 'a@uob.iq', stageStudents: const []),
      throwsA(isA<StudentExists>().having((e) => e.existing.stageId, 'stage', '4-evening')),
    );
    expect((await db.doc('students/900').get()).data()!['fullName'], 'سارة علي كاظم حسن');
  });

  testWidgets('a manager of both studies moves an evening student to the morning one', (tester) async {
    const evening = StageRef(2, Shift.evening);
    final db = await seed();
    await db.doc('students/300').set(Student(universityId: '300', fullName: 'حسين علي كاظم جواد', stage: evening).toMap());
    final env = await pumpApp(
      tester,
      firestore: db,
      user: MockUser(email: sm, isEmailVerified: true),
      profile: AppUser(email: sm, name: 'مسؤول', roles: const {UserRole.stageManager}, stageScopes: [stage.id, evening.id]),
    );
    final tile = find.byKey(const Key('home.students'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('students.stage')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('المرحلة الثانية — مسائي').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('students.row.300')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('student.transfer')));
    await tester.pumpAndSettle();
    // The same level in the other study is proposed.
    expect(find.descendant(of: find.byKey(const Key('transfer.stage')), matching: find.text('المرحلة الثانية — صباحي')), findsOneWidget);
    await tester.tap(find.byKey(const Key('transfer.confirm')));
    await tester.pumpAndSettle();
    expect((await env.db.doc('students/300').get()).data()!['stageId'], stage.id);
    expect(find.byKey(const Key('student.transfer')), findsNothing, reason: 'both dialogs closed');
  });

  testWidgets('a student missing from the practical groups is flagged and put into one group in every course', (tester) async {
    final db = await seed();
    final os = Course(code: 'CS202', name: 'نظم التشغيل', stage: stage, semester: 1, units: 2, hasPractical: true);
    await db.doc('courses/${os.id}').set(os.toMap());
    for (final name in ['A', 'B']) {
      await db.doc('groups/${os.id}__$name').set({
        'courseId': os.id,
        'stageId': stage.id,
        'name': name,
        'studentIds': name == 'A' ? ['100'] : <String>[],
      });
    }
    await db.doc('students/101').set(Student(universityId: '101', fullName: 'مريم كاظم علي حسين', stage: stage).toMap());
    await db.doc('groups/${course.id}__A').update({'studentIds': ['101']});
    await db.doc('groups/${os.id}__B').update({'studentIds': ['101']});
    final env = await pumpApp(
      tester,
      firestore: db,
      user: MockUser(email: sm, isEmailVerified: true),
      profile: AppUser(email: sm, name: 'مسؤول', roles: const {UserRole.stageManager}, stageScopes: [stage.id]),
    );
    final tile = find.byKey(const Key('home.students'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();

    // 100 is in no group of CS201; 101 is in one group of each course.
    expect(find.byKey(const Key('students.missing.100')), findsOneWidget);
    expect(find.byKey(const Key('students.missing.101')), findsNothing);
    await tester.tap(find.byKey(const Key('students.noGroup')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('students.row.101')), findsNothing, reason: 'only students missing a group');

    await tester.tap(find.byKey(const Key('students.row.100')));
    await tester.pumpAndSettle();
    expect(find.text('ليس في أي مجموعة'), findsOneWidget);
    // «المجموعة نفسها في كل المواد» → B.
    await tester.tap(find.byKey(const ValueKey('student.groups.all.')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('مجموعة B').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('student.save')));
    await tester.pumpAndSettle();

    Future<List<Object?>> ids(String id) async => (await env.db.doc('groups/$id').get()).data()!['studentIds'] as List;
    expect(await ids('${course.id}__B'), ['100']);
    expect(await ids('${os.id}__B'), ['101', '100']);
    expect(await ids('${os.id}__A'), isEmpty, reason: 'moved out of A');
    expect(await ids('${course.id}__A'), ['101']);
    final audit = [for (final d in (await env.db.collection('auditLog').get()).docs) d.data()];
    expect(audit.single['action'], 'student.groups', reason: 'no field changed, so no student.update');
    expect(audit.single['before'], {'CS201': '', 'CS202': 'A'});
    expect(audit.single['after'], {'CS201': 'B', 'CS202': 'B'});
    expect(find.byKey(const Key('students.missing.100')), findsNothing);
  });

  testWidgets('moving a student to the other section asks for a group of that section', (tester) async {
    final db = await seed();
    for (final (name, section, ids) in [('A', 'أ', ['100']), ('B', 'أ', <String>[]), ('C', 'ب', ['110']), ('D', 'ب', <String>[])]) {
      await db.doc('groups/${course.id}__$name').set({
        'courseId': course.id,
        'stageId': stage.id,
        'name': name,
        'section': section,
        'studentIds': ids,
      });
    }
    await db.doc('students/110').set(Student(universityId: '110', fullName: 'حسن جاسم علي كريم', stage: stage, section: 'ب').toMap());
    final env = await pumpApp(
      tester,
      firestore: db,
      user: MockUser(email: sm, isEmailVerified: true),
      profile: AppUser(email: sm, name: 'مسؤول', roles: const {UserRole.stageManager}, stageScopes: [stage.id]),
    );
    final tile = find.byKey(const Key('home.students'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('students.row.100')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('student.groups.${course.id}.${course.id}__A')), findsOneWidget);

    await tester.tap(find.byKey(const Key('student.section')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('شعبة ب').last);
    await tester.pumpAndSettle();
    // The group of section أ is dropped; the student must pick one of ب.
    expect(find.byKey(ValueKey('student.groups.${course.id}.null')), findsOneWidget);
    expect(find.text('اختر مجموعته في شعبة ب'), findsOneWidget);
    await tester.tap(find.byKey(ValueKey('student.groups.${course.id}.null')));
    await tester.pumpAndSettle();
    expect(find.text('مجموعة D · شعبة ب (0)'), findsWidgets);
    await tester.tap(find.text('مجموعة D · شعبة ب (0)').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('student.save')));
    await tester.pumpAndSettle();

    Future<List<Object?>> ids(String id) async => (await env.db.doc('groups/$id').get()).data()!['studentIds'] as List;
    expect((await env.db.doc('students/100').get()).data()!['section'], 'ب');
    expect(await ids('${course.id}__D'), ['100']);
    expect(await ids('${course.id}__A'), isEmpty);
  });

  testWidgets('a stage manager deletes a student added by mistake, with absences and groups', (tester) async {
    final db = await seed();
    await db.doc('groups/${course.id}__A').update({'studentIds': ['100']});
    await db.doc('stats/${course.id}__100').set({
      'courseId': course.id, 'studentId': '100', 'stageId': stage.id, 'bySession': {'s1': 'absent', 's2': 'excluded'},
    });
    final env = await pumpApp(
      tester,
      firestore: db,
      user: MockUser(email: sm, isEmailVerified: true),
      profile: AppUser(email: sm, name: 'مسؤول', roles: const {UserRole.stageManager}, stageScopes: [stage.id]),
    );
    final tile = find.byKey(const Key('home.students'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('students.row.100')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('student.delete')));
    await tester.tap(find.byKey(const Key('student.delete')));
    await tester.pumpAndSettle();
    expect(find.textContaining('غياب واحد'), findsOneWidget, reason: 'the excluded lecture is not an absence');
    await tester.tap(find.text('حذف الطالب').last);
    await tester.pumpAndSettle();

    expect((await env.db.doc('students/100').get()).exists, isFalse);
    expect((await env.db.doc('stats/${course.id}__100').get()).exists, isFalse);
    expect((await env.db.doc('groups/${course.id}__A').get()).data()!['studentIds'], isEmpty);
    final audit = (await env.db.collection('auditLog').get()).docs.single.data();
    expect(audit['action'], 'student.delete');
    expect((audit['before'] as Map)['fullName'], 'علي حسن كريم جاسم');
    expect(find.byKey(const Key('students.row.100')), findsNothing);
  });
}
