import '../../auth/domain/permissions.dart';

/// Who a new feature is for.
enum WhatsNewAudience {
  /// Everyone who records attendance (every active account).
  everyone,

  /// Admins and stage managers («الطلبة»، «الربط»).
  managers,

  /// Admins only (what only they can do, like adding courses).
  admins,
}

/// A feature in «ما الجديد»: [id] picks its title and explanation in the
/// ARB files (`whatsNewTitle`/`whatsNewBody`, select on the ID).
final class WhatsNewItem {
  const WhatsNewItem(this.id, this.audience, this.since);

  final String id;
  final WhatsNewAudience audience;

  /// The release (`yyyy-MM-dd`) that brought it: the dialog shown on its own
  /// lists only what came after the release the device saw last.
  final String since;
}

/// «ما الجديد» (طلب القسم: رسالة تعرّف المستخدم بالميزات الجديدة بشرح
/// بسيط): shown once on the home screen after an update brings a new
/// [release], then from the profile. To announce a feature, add an item
/// (newest first) with its ARB texts and `since` = the new [release]; a
/// phone that saw an older release shows only the items after it.
abstract final class WhatsNew {
  static const release = '2026-12-17';

  static const items = [
    WhatsNewItem('courseEdit', WhatsNewAudience.admins, '2026-12-17'),
    WhatsNewItem('lectureDelete', WhatsNewAudience.everyone, '2026-12-16'),
    WhatsNewItem('sectionGroups', WhatsNewAudience.managers, '2026-12-16'),
    WhatsNewItem('studentGroups', WhatsNewAudience.managers, '2026-12-16'),
    WhatsNewItem('sectionMove', WhatsNewAudience.managers, '2026-12-16'),
    WhatsNewItem('studentDelete', WhatsNewAudience.managers, '2026-12-16'),
  ];

  /// The items [perms] can use, in order; with [after], only those of a
  /// later release.
  static List<WhatsNewItem> forUser(Permissions perms, {String? after}) => [
        for (final i in items)
          if ((after == null || i.since.compareTo(after) > 0) &&
              switch (i.audience) {
                WhatsNewAudience.everyone => perms.canRecordAttendance,
                WhatsNewAudience.managers => perms.canManageStudents,
                WhatsNewAudience.admins => perms.canImportCourses,
              })
            i,
      ];

  /// Whether to show the dialog on its own: something for this user from a
  /// release this device has not seen.
  static bool shouldShow({required String? seen, required Permissions perms}) =>
      seen != release && forUser(perms, after: seen).isNotEmpty;
}
