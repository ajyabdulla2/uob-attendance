import '../../courses/domain/practical_group.dart';

/// A student's practical groups in a stage, one per course that has groups
/// («مجاميع الطالب»): read from the stage's groups, and the writes that
/// change them. Pure, so the student dialog and the student list share it.
final class StudentGroups {
  const StudentGroups._(this.byCourse, this.current);

  /// Groups of each course that has groups, by course ID.
  final Map<String, List<PracticalGroup>> byCourse;

  /// Course ID → the group ID holding the student (absent = no group).
  final Map<String, String> current;

  factory StudentGroups.of(String studentId, Map<String, List<PracticalGroup>> stageGroups) {
    final byCourse = <String, List<PracticalGroup>>{
      for (final MapEntry(key: c, value: list) in stageGroups.entries)
        if (list.isNotEmpty) c: list,
    };
    final current = <String, String>{
      for (final MapEntry(key: c, value: list) in byCourse.entries)
        for (final g in list)
          if (g.studentIds.contains(studentId)) c: g.id,
    };
    return StudentGroups._(byCourse, current);
  }

  /// Courses with groups where the student is in none.
  List<String> get missing => [for (final c in byCourse.keys) if (!current.containsKey(c)) c];

  /// Group names found in any course, in order (A, B, … AA).
  List<String> get names {
    final all = {for (final list in byCourse.values) for (final g in list) g.name}.toList();
    return all..sort((a, b) => a.length != b.length ? a.length.compareTo(b.length) : a.compareTo(b));
  }

  /// The group named [name] in [courseId], if it has one.
  String? groupNamed(String courseId, String name) {
    for (final g in byCourse[courseId] ?? const <PracticalGroup>[]) {
      if (g.name == name) return g.id;
    }
    return null;
  }

  /// What to write to go from [current] to [wanted] (course ID → group ID,
  /// absent = no group): the groups to take the student out of — every group
  /// of a changed course that holds them, so a stray double membership is
  /// cleaned too — and those to add them to.
  ({Set<String> removeFrom, Set<String> addTo}) changes(String studentId, Map<String, String> wanted) {
    final removeFrom = <String>{}, addTo = <String>{};
    for (final MapEntry(key: c, value: list) in byCourse.entries) {
      final want = wanted[c];
      if (want == current[c]) continue;
      for (final g in list) {
        if (g.id != want && g.studentIds.contains(studentId)) removeFrom.add(g.id);
      }
      if (want != null) addTo.add(want);
    }
    return (removeFrom: removeFrom, addTo: addTo);
  }
}
