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
}
