import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uob_attendance/core/domain/stage_ref.dart';
import 'package:uob_attendance/features/auth/domain/app_user.dart';
import 'package:uob_attendance/features/courses/domain/course.dart';

import '../helpers/pump_app.dart';

void main() {
  const stage = StageRef(1, Shift.morning);
  final course = Course(code: 'CS101', name: 'أساسيات البرمجة', stage: stage, semester: 1, units: 3, hasPractical: true);

  testWidgets('an admin adds a course for both studies and edits another, in «الربط»', (tester) async {
    final env = await pumpApp(
      tester,
      user: MockUser(email: adminEmail, isEmailVerified: true),
      profile: const AppUser(email: adminEmail, name: 'المدير', roles: {UserRole.superAdmin}),
    );
    await env.db.doc('courses/${course.id}').set(course.toMap());
    await tester.tap(find.text('الربط'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('assignments.addCourse')));
    await tester.pumpAndSettle();
    // A code already in the stage is refused.
    await tester.enterText(find.byKey(const Key('course.code')), 'cs101');
    await tester.enterText(find.byKey(const Key('course.name')), 'مكررة');
    await tester.tap(find.byKey(const Key('course.save')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('course.error')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('course.code')), 'MA102');
    await tester.enterText(find.byKey(const Key('course.name')), 'رياضيات');
    await tester.enterText(find.byKey(const Key('course.units')), '٤');
    await tester.tap(find.byKey(const Key('course.practical')));
    await tester.tap(find.byKey(const Key('course.bothShifts')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('course.save')));
    await tester.pumpAndSettle();
    final added = (await env.db.doc('courses/MA102_1-morning').get()).data()!;
    expect([added['name'], added['units'], added['hasPractical']], ['رياضيات', 4, false]);
    expect((await env.db.doc('courses/MA102_1-evening').get()).exists, isTrue);
    expect(find.text('رياضيات'), findsOneWidget, reason: 'listed in the stage');

    await tester.tap(find.text('أساسيات البرمجة'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('assignments.editCourse.${course.id}')));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byKey(const Key('course.code'))).enabled, isFalse);
    await tester.enterText(find.byKey(const Key('course.name')), 'البرمجة 1');
    await tester.tap(find.byKey(const Key('course.semester')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('سنوية (الفصلان معاً)').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('course.save')));
    await tester.pumpAndSettle();
    final edited = (await env.db.doc('courses/${course.id}').get()).data()!;
    expect([edited['name'], edited['semester']], ['البرمجة 1', 0]);
    expect(find.textContaining('سنوية'), findsWidgets, reason: 'the card says the course is annual');
    expect(find.text('البرمجة 1'), findsOneWidget);
  });

  testWidgets('a stage manager does not see course editing', (tester) async {
    final env = await pumpApp(
      tester,
      user: MockUser(email: 'sm@uob.iq', isEmailVerified: true),
      profile: AppUser(email: 'sm@uob.iq', name: 'مسؤول', roles: const {UserRole.stageManager}, stageScopes: [stage.id]),
    );
    await env.db.doc('courses/${course.id}').set(course.toMap());
    await tester.tap(find.text('الربط'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('assignments.addCourse')), findsNothing);
    await tester.tap(find.text('أساسيات البرمجة'));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('assignments.editCourse.${course.id}')), findsNothing);
  });
}
