import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uob_attendance/features/auth/domain/app_user.dart';
import 'package:uob_attendance/features/auth/domain/permissions.dart';
import 'package:uob_attendance/features/whats_new/domain/whats_new.dart';

import '../../helpers/pump_app.dart';

void main() {
  const teacher = AppUser(email: 't@uob.iq', name: 'ت', roles: {UserRole.teacher});
  const manager = AppUser(email: 'sm@uob.iq', name: 'م', roles: {UserRole.stageManager}, stageScopes: ['1-morning']);

  test('a teacher sees what a teacher uses; a manager sees everything', () {
    expect(WhatsNew.forUser(const Permissions(teacher)).map((i) => i.id), ['lectureDelete']);
    expect(WhatsNew.forUser(const Permissions(manager)).length, WhatsNew.items.where((i) => i.audience != WhatsNewAudience.admins).length);
    expect(WhatsNew.shouldShow(seen: null, perms: const Permissions(teacher)), isTrue);
    expect(WhatsNew.shouldShow(seen: '2000-01-01', perms: const Permissions(teacher)), isTrue, reason: 'an older release');
    expect(WhatsNew.shouldShow(seen: WhatsNew.release, perms: const Permissions(teacher)), isFalse);
  });

  test('after an update only the newer items show; admins get theirs', () {
    const admin = AppUser(email: 'a@uob.iq', name: 'م', roles: {UserRole.superAdmin});
    expect(WhatsNew.forUser(const Permissions(admin), after: '2026-12-16').map((i) => i.id), ['courseEdit']);
    expect(WhatsNew.shouldShow(seen: '2026-12-16', perms: const Permissions(admin)), isTrue);
    // Nothing new for a teacher or a stage manager since 2026-12-16.
    expect(WhatsNew.shouldShow(seen: '2026-12-16', perms: const Permissions(teacher)), isFalse);
    expect(WhatsNew.shouldShow(seen: '2026-12-16', perms: const Permissions(manager)), isFalse);
    expect(WhatsNew.forUser(const Permissions(manager)).map((i) => i.id), isNot(contains('courseEdit')));
  });

  testWidgets('after an update the dialog shows once, then from the profile', (tester) async {
    await pumpApp(
      tester,
      user: MockUser(email: teacher.email, isEmailVerified: true),
      profile: teacher,
      prefs: const {'whatsNew.seen': '2000-01-01'},
    );
    expect(find.byKey(const Key('whatsNew.dialog')), findsOneWidget);
    expect(find.text('حذف محاضرة سُجّلت بالخطأ'), findsOneWidget);
    expect(find.text('المجاميع داخل كل شعبة'), findsNothing, reason: 'for managers');
    await tester.tap(find.byKey(const Key('whatsNew.ok')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('whatsNew.dialog')), findsNothing);

    await tester.tap(find.text('الملف الشخصي').last);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('whatsNew.dialog')), findsNothing, reason: 'seen: not again on its own');
    final tile = find.byKey(const Key('profile.whatsNew'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('whatsNew.dialog')), findsOneWidget);
  });
}
