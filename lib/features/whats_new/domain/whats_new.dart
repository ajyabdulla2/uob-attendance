import '../../auth/domain/permissions.dart';

/// Who a new feature is for.
enum WhatsNewAudience {
  /// Everyone who records attendance (every active account).
  everyone,

  /// Admins and stage managers («الطلبة»، «الربط»).
  managers,
}

/// A feature in «ما الجديد»: [id] picks its title and explanation in the
/// ARB files (`whatsNewTitle`/`whatsNewBody`, select on the ID).
final class WhatsNewItem {
  const WhatsNewItem(this.id, this.audience);

  final String id;
  final WhatsNewAudience audience;
}

/// «ما الجديد» (طلب القسم: رسالة تعرّف المستخدم بالميزات الجديدة بشرح
/// بسيط): shown once on the home screen after an update brings a new
/// [release], then from the profile. To announce new features, replace
/// [items] (and their ARB texts) and change [release]; a phone that has
/// seen an older release shows the dialog again.
abstract final class WhatsNew {
  static const release = '2026-12-16';

  static const items = [
    WhatsNewItem('lectureDelete', WhatsNewAudience.everyone),
    WhatsNewItem('sectionGroups', WhatsNewAudience.managers),
    WhatsNewItem('studentGroups', WhatsNewAudience.managers),
    WhatsNewItem('sectionMove', WhatsNewAudience.managers),
    WhatsNewItem('studentDelete', WhatsNewAudience.managers),
  ];

  /// The items [perms] can use, in order.
  static List<WhatsNewItem> forUser(Permissions perms) => [
        for (final i in items)
          if (switch (i.audience) {
            WhatsNewAudience.everyone => perms.canRecordAttendance,
            WhatsNewAudience.managers => perms.canManageStudents,
          })
            i,
      ];

  /// Whether to show the dialog on its own: a release not yet seen on this
  /// device, with something for this user.
  static bool shouldShow({required String? seen, required Permissions perms}) =>
      seen != release && forUser(perms).isNotEmpty;
}
