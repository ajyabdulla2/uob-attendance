import 'package:flutter_test/flutter_test.dart';
import 'package:uob_attendance/features/courses/domain/practical_group.dart';
import 'package:uob_attendance/features/students/domain/student_groups.dart';

void main() {
  PracticalGroup g(String course, String name, List<String> ids) =>
      PracticalGroup(courseId: course, stageId: '2-morning', name: name, studentIds: ids);

  // Records compare their sets by identity: compare the sets themselves.
  Map<String, Set<String>> plain(({Set<String> removeFrom, Set<String> addTo}) c) =>
      {'remove': c.removeFrom, 'add': c.addTo};

  final stage = {
    'CS201': [g('CS201', 'A', ['1', '2']), g('CS201', 'B', ['3'])],
    'CS202': [g('CS202', 'A', ['2']), g('CS202', 'B', ['3']), g('CS202', 'C', [])],
    'CS203': <PracticalGroup>[], // no groups yet: ignored
  };

  test('reads the student\'s group in every course with groups, and where they are in none', () {
    final s = StudentGroups.of('1', stage);
    expect(s.byCourse.keys, ['CS201', 'CS202']);
    expect(s.current, {'CS201': 'CS201__A'});
    expect(s.missing, ['CS202']);
    expect(s.names, ['A', 'B', 'C']);
    expect(s.groupNamed('CS201', 'C'), isNull);
    expect(StudentGroups.of('3', stage).missing, isEmpty);
  });

  test('changes: join where missing, move between groups, leave, or nothing', () {
    final s = StudentGroups.of('1', stage);
    expect(plain(s.changes('1', {'CS201': 'CS201__A'})), {'remove': <String>{}, 'add': <String>{}},
        reason: 'unchanged');
    expect(plain(s.changes('1', {'CS201': 'CS201__B', 'CS202': 'CS202__B'})),
        {'remove': {'CS201__A'}, 'add': {'CS201__B', 'CS202__B'}});
    expect(plain(s.changes('1', {})), {'remove': {'CS201__A'}, 'add': <String>{}}, reason: 'no group');
  });

  test('a stray double membership is cleaned when the course changes', () {
    final twice = {
      'CS201': [g('CS201', 'A', ['1']), g('CS201', 'B', ['1']), g('CS201', 'C', [])],
    };
    final s = StudentGroups.of('1', twice);
    expect(plain(s.changes('1', {'CS201': 'CS201__C'})), {'remove': {'CS201__A', 'CS201__B'}, 'add': {'CS201__C'}});
  });

  test('groups made per section: names offered for a section, and groups kept after a move', () {
    PracticalGroup sg(String course, String name, String section, List<String> ids) =>
        PracticalGroup(courseId: course, stageId: '1-morning', name: name, section: section, studentIds: ids);
    final bySection = {
      'CS101': [sg('CS101', 'A', 'أ', ['1']), sg('CS101', 'B', 'أ', []), sg('CS101', 'C', 'ب', []), sg('CS101', 'D', 'ب', [])],
      'CS102': [sg('CS102', 'A', 'أ', ['1']), sg('CS102', 'C', 'ب', []), sg('CS102', 'X', '', [])],
    };
    final s = StudentGroups.of('1', bySection);
    expect(s.bySection, isTrue);
    expect(s.sectionOf('CS101__C'), 'ب');
    expect(s.namesFor('ب'), ['C', 'D', 'X'], reason: 'that section\'s groups and whole-stage ones');
    expect(s.namesFor(''), ['A', 'B', 'C', 'D', 'X']);
    // Moving to section ب: the groups of أ must be chosen again; others stay.
    expect(s.keepInSection({'CS101': 'CS101__A', 'CS102': 'CS102__X'}, 'ب'), {'CS102': 'CS102__X'});
    expect(s.keepInSection({'CS101': 'CS101__A'}, 'أ'), {'CS101': 'CS101__A'});
    // Groups of the whole stage: every name, nothing dropped.
    final plainStage = StudentGroups.of('1', stage);
    expect(plainStage.bySection, isFalse);
    expect(plainStage.namesFor('ب'), plainStage.names);
    expect(plainStage.keepInSection({'CS201': 'CS201__A'}, 'ب'), {'CS201': 'CS201__A'});
  });
}
