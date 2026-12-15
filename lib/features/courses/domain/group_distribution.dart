import '../../students/domain/student.dart';
import 'practical_group.dart';

/// Distributes students over [groupCount] practical groups «بالتساوي أبجدياً»:
/// students are sorted alphabetically (by sortKey) and cut into contiguous
/// blocks whose sizes differ by at most one (earlier groups get the extra).
///
/// Students who do not attend lectures (محمَّل، مؤجل، منسحب…) are skipped.
List<List<Student>> distributeAlphabetically(Iterable<Student> students, int groupCount) {
  if (groupCount < 1) throw ArgumentError.value(groupCount, 'groupCount', 'must be ≥ 1');
  final sorted = students.where((s) => s.attendsLectures).toList()..sort(Student.compare);
  final base = sorted.length ~/ groupCount;
  final extra = sorted.length % groupCount;
  final groups = <List<Student>>[];
  var start = 0;
  for (var g = 0; g < groupCount; g++) {
    final size = base + (g < extra ? 1 : 0);
    groups.add(sorted.sublist(start, start + size));
    start += size;
  }
  return groups;
}

/// One practical group of a section-wise distribution.
typedef SectionGroup = ({String name, String section, List<Student> members});

/// «توزيع المجاميع داخل كل شعبة»: [perSection] groups in every section,
/// each section split alphabetically like [distributeAlphabetically]. Names
/// run on across sections in section order (أ: A, B, C — ب: D, E, F), so a
/// group's name tells which section it belongs to. Students without a section
/// get their own groups after the sections.
List<SectionGroup> distributeBySection(Iterable<Student> students, int perSection) {
  if (perSection < 1) throw ArgumentError.value(perSection, 'perSection', 'must be ≥ 1');
  final bySection = <String, List<Student>>{};
  for (final s in students.where((s) => s.attendsLectures)) {
    (bySection[s.section] ??= []).add(s);
  }
  final sections = bySection.keys.where((s) => s.isNotEmpty).toList()..sort();
  if (bySection.containsKey('')) sections.add('');
  final out = <SectionGroup>[];
  for (final section in sections) {
    for (final members in distributeAlphabetically(bySection[section]!, perSection)) {
      out.add((name: PracticalGroup.nameFor(out.length), section: section, members: members));
    }
  }
  return out;
}
