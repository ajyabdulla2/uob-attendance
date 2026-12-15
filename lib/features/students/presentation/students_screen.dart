import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/stage_ref.dart';
import '../../../core/utils/arabic_text.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_providers.dart';
import '../../courses/application/courses_providers.dart';
import '../../courses/domain/course.dart';
import '../../courses/domain/practical_group.dart';
import '../application/students_providers.dart';
import '../data/students_repository.dart';
import '../domain/student.dart';
import '../domain/student_groups.dart';

/// «الطلبة» (admins, and a stage manager for their stages): the students of
/// a stage, with adding one student who joined after the import (e.g.
/// transferred to the department) and editing one — the import stays the
/// way to bring in many.
class StudentsScreen extends ConsumerStatefulWidget {
  const StudentsScreen({super.key});

  @override
  ConsumerState<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends ConsumerState<StudentsScreen> {
  StageRef? _stage;
  String _query = '';

  /// Only students missing a practical group in some course.
  bool _noGroupOnly = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stages = ref.watch(permissionsProvider).manageableStages;
    final stage = _stage != null && stages.contains(_stage) ? _stage : stages.firstOrNull;
    final students = stage == null ? null : ref.watch(stageStudentsProvider(stage.id));
    final stageGroups = stage == null ? null : ref.watch(stageGroupsProvider(stage.id)).value;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.studentsTitle)),
      floatingActionButton: stage == null || students?.value == null
          ? null
          : FloatingActionButton.extended(
              key: const Key('students.add'),
              icon: const Icon(Icons.person_add_alt_1),
              label: Text(l10n.studentsAdd),
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => StudentDialog(stage: stage, stageStudents: students!.value!),
              ),
            ),
      body: stage == null
          ? Center(child: MessageView(icon: Icons.lock_outline, title: l10n.assignmentsNoStages))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: DropdownButtonFormField<StageRef>(
                    key: const Key('students.stage'),
                    initialValue: stage,
                    decoration: InputDecoration(labelText: l10n.assignmentsPickStage, prefixIcon: const Icon(Icons.layers)),
                    items: [for (final s in stages) DropdownMenuItem(value: s, child: Text(l10n.stage(s)))],
                    onChanged: (s) => setState(() {
                      _stage = s;
                      _noGroupOnly = false;
                    }),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    key: const Key('students.search'),
                    decoration: InputDecoration(hintText: l10n.coursePanelSearch, prefixIcon: const Icon(Icons.search)),
                    onChanged: (v) => setState(() => _query = ArabicText.normalizeForCompare(v)),
                  ),
                ),
                Expanded(
                  child: AsyncBody<List<Student>>(
                    value: students!,
                    data: (all) {
                      // Courses with groups where each attending student is in none.
                      final missing = <String, int>{
                        if (stageGroups != null)
                          for (final s in all)
                            if (s.attendsLectures) s.id: StudentGroups.of(s.id, stageGroups).missing.length,
                      };
                      final noGroup = missing.values.where((n) => n > 0).length;
                      final shown = [
                        for (final s in all)
                          if ((_query.isEmpty ||
                                  ArabicText.normalizeForCompare(s.fullName).contains(_query) ||
                                  s.universityId.contains(_query)) &&
                              (!_noGroupOnly || (missing[s.id] ?? 0) > 0))
                            s,
                      ];
                      if (all.isEmpty) {
                        return Center(child: MessageView(icon: Icons.group_off, title: l10n.recordNoStudents));
                      }
                      return ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 88), // clear the FAB
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(l10n.reportStudentCount(all.length),
                                    style: Theme.of(context).textTheme.bodySmall),
                              ),
                              if (noGroup > 0 || _noGroupOnly)
                                FilterChip(
                                  key: const Key('students.noGroup'),
                                  avatar: const Icon(Icons.group_off, size: 18),
                                  label: Text(l10n.studentsFilterNoGroup(noGroup)),
                                  selected: _noGroupOnly,
                                  onSelected: (v) => setState(() => _noGroupOnly = v),
                                ),
                            ],
                          ),
                          for (final s in shown)
                            Card(
                              child: ListTile(
                                key: Key('students.row.${s.id}'),
                                title: Text(s.fullName),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text([
                                      bidiIsolate(s.universityId),
                                      if (s.section.isNotEmpty) l10n.sectionLabel(s.section),
                                      if (s.status != StudentStatus.continuing) l10n.studentStatus(s.status),
                                      if (s.carryOver) l10n.fieldCarryOver,
                                    ].join(' · ')),
                                    if ((missing[s.id] ?? 0) > 0)
                                      Text(
                                        l10n.studentsMissingGroups(missing[s.id]!),
                                        key: Key('students.missing.${s.id}'),
                                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                                      ),
                                  ],
                                ),
                                trailing: const Icon(Icons.edit_outlined),
                                onTap: () => showDialog<void>(
                                  context: context,
                                  builder: (_) => StudentDialog(stage: stage, stageStudents: all, student: s),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

/// Add ([student] null) or edit one student of [stage].
class StudentDialog extends ConsumerStatefulWidget {
  const StudentDialog({super.key, required this.stage, required this.stageStudents, this.student});

  final StageRef stage;
  final List<Student> stageStudents;
  final Student? student;

  @override
  ConsumerState<StudentDialog> createState() => _StudentDialogState();
}

class _StudentDialogState extends ConsumerState<StudentDialog> {
  late final _id = TextEditingController(text: widget.student?.universityId ?? '');
  late final _name = TextEditingController(text: widget.student?.fullName ?? '');
  late String _section = widget.student?.section ?? '';
  late StudentStatus _status = widget.student?.status ?? StudentStatus.transferredIn;
  late bool _carryOver = widget.student?.carryOver ?? false;

  /// Practical course → chosen group ID: the groups to join when adding;
  /// when editing, the wanted groups (filled from the current ones on the
  /// first build that has them, see [_wanted]).
  final _groups = <String, String>{};

  /// Editing: the student's groups as loaded, once known.
  StudentGroups? _loaded;
  bool _busy = false;
  String? _error;

  bool get _adding => widget.student == null;

  @override
  void dispose() {
    _id.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final student = Student(
      universityId: _id.text,
      fullName: _name.text,
      stage: widget.stage,
      section: _section,
      status: _status,
      carryOver: _carryOver,
    );
    if (student.universityId.isEmpty || student.fullName.isEmpty) {
      setState(() => _error = l10n.studentsRequired);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final repo = ref.read(studentsRepositoryProvider);
    final actor = ref.read(signedInUserProvider).id;
    try {
      if (_adding) {
        await repo.add(student, actor: actor, stageStudents: widget.stageStudents, groupIds: _groups.values.toList());
      } else {
        final loaded = _loaded;
        final change = loaded?.changes(student.id, _groups);
        String label(String courseId, String? groupId) {
          if (groupId == null) return '';
          for (final g in loaded!.byCourse[courseId]!) {
            if (g.id == groupId) return g.name;
          }
          return '';
        }

        final codes = {for (final c in ref.read(stageCoursesProvider(widget.stage.id)).value ?? const <Course>[]) c.id: c.code};
        final changed = loaded == null
            ? const <String>[]
            : [for (final c in loaded.byCourse.keys) if (loaded.current[c] != _groups[c]) c];
        await repo.update(
          widget.student!,
          student,
          actor: actor,
          removeFrom: change?.removeFrom ?? const {},
          addTo: change?.addTo ?? const {},
          groupsBefore: {for (final c in changed) codes[c] ?? c: label(c, loaded!.current[c])},
          groupsAfter: {for (final c in changed) codes[c] ?? c: label(c, _groups[c])},
        );
      }
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.pop(context);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(_adding ? l10n.studentsAdded(student.fullName) : l10n.studentsSaved)));
    } on StudentExists catch (e) {
      if (mounted) {
        setState(() => _error = l10n.studentsExists(e.existing.fullName, l10n.stageId(e.existing.stageId)));
      }
    } on StudentElsewhere {
      if (mounted) setState(() => _error = l10n.studentsElsewhere);
    } on Object catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final student = widget.student!;
    final repo = ref.read(studentsRepositoryProvider);
    final actor = ref.read(signedInUserProvider).id;
    setState(() => _busy = true);
    try {
      final impact = await repo.deletionImpact(student);
      if (!mounted) return;
      final ok = await confirmDialog(
        context,
        title: l10n.studentsDeleteTitle,
        body: [
          l10n.studentsDeleteBody(student.fullName),
          if (impact.absences > 0 || impact.leaves > 0) l10n.studentsDeleteHistory(impact.absences, impact.leaves),
        ].join('\n\n'),
        confirmLabel: l10n.studentsDelete,
        destructive: true,
      );
      if (!ok || !mounted) return;
      await repo.delete(student, actor: actor);
      if (!mounted) return;
      Navigator.pop(context);
      showSnack(context, l10n.studentsDeleted(student.fullName));
    } on Object catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _setSection(String section) {
    _section = section;
    final loaded = _loaded;
    if (loaded == null) return;
    final kept = loaded.keepInSection(_groups, section);
    _groups
      ..clear()
      ..addAll(kept);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final sections = {
      for (final s in widget.stageStudents)
        if (s.section.isNotEmpty) s.section,
      if (_section.isNotEmpty) _section,
    }.toList()
      ..sort();
    final courses = ref.watch(stageCoursesProvider(widget.stage.id)).value ?? const <Course>[];
    final stageGroups = ref.watch(stageGroupsProvider(widget.stage.id)).value;
    if (_loaded == null && stageGroups != null) {
      _loaded = StudentGroups.of(widget.student?.id ?? '', stageGroups);
      _groups.addAll(_loaded!.current);
    }
    final words = ArabicText.wordCount(_name.text);
    final canTransfer = !_adding && ref.watch(permissionsProvider).manageableStages.any((s) => s != widget.stage);
    const gap = SizedBox(height: 12);
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      title: Text(_adding ? l10n.studentsAdd : l10n.studentsEdit),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // «نقل إلى مرحلة أخرى» beside the stage it changes; not among
              // the actions, where three buttons do not fit a phone's width.
              Row(
                children: [
                  Expanded(child: Text(l10n.stage(widget.stage), style: theme.textTheme.bodySmall)),
                  if (canTransfer)
                    TextButton.icon(
                      key: const Key('student.transfer'),
                      icon: const Icon(Icons.swap_horiz),
                      label: Text(l10n.transferAction),
                      onPressed: _busy
                          ? null
                          : () async {
                              final navigator = Navigator.of(context);
                              final moved = await showDialog<bool>(
                                context: context,
                                builder: (_) => TransferDialog(student: widget.student!),
                              );
                              if (moved == true) navigator.pop();
                            },
                    ),
                ],
              ),
              gap,
              TextField(
                key: const Key('student.id'),
                controller: _id,
                enabled: _adding && !_busy,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(labelText: l10n.fieldUniversityId),
              ),
              gap,
              TextField(
                key: const Key('student.name'),
                controller: _name,
                enabled: !_busy,
                decoration: InputDecoration(
                  labelText: l10n.fieldFullName,
                  helperText: _name.text.trim().isNotEmpty && words < 4 ? l10n.studentsNameHint : null,
                ),
                onChanged: (_) => setState(() {}),
              ),
              if (sections.isNotEmpty) ...[
                gap,
                DropdownButtonFormField<String>(
                  key: const Key('student.section'),
                  initialValue: _section,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l10n.fieldSection),
                  items: [
                    DropdownMenuItem(value: '', child: Text(l10n.studentsNoSection)),
                    for (final s in sections) DropdownMenuItem(value: s, child: Text(l10n.sectionLabel(s))),
                  ],
                  // Moving to another section: groups made for the old one
                  // must be chosen again (طلب القسم: النقل بين الشعبتين).
                  onChanged: _busy ? null : (v) => setState(() => _setSection(v ?? '')),
                ),
              ],
              gap,
              DropdownButtonFormField<StudentStatus>(
                key: const Key('student.status'),
                initialValue: _status,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.fieldStatus),
                items: [
                  for (final s in StudentStatus.values) DropdownMenuItem(value: s, child: Text(l10n.studentStatus(s))),
                ],
                onChanged: _busy ? null : (v) => setState(() => _status = v ?? _status),
              ),
              SwitchListTile(
                key: const Key('student.carryOver'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.fieldCarryOver),
                subtitle: Text(l10n.studentsCarryOverHelp, style: theme.textTheme.bodySmall),
                value: _carryOver,
                onChanged: _busy ? null : (v) => setState(() => _carryOver = v),
              ),
              GroupChooser(
                courses: courses,
                groups: _loaded,
                wanted: _groups,
                section: _section,
                showMissing: !_adding,
                note: _adding ? null : l10n.studentsGroupsNote,
                enabled: !_busy,
                onChanged: (courseId, groupId) => setState(() {
                  if (groupId == null) {
                    _groups.remove(courseId);
                  } else {
                    _groups[courseId] = groupId;
                  }
                }),
              ),
              if (_adding) ...[
                const SizedBox(height: 8),
                Text(l10n.studentsPhonesNote, style: theme.textTheme.bodySmall),
              ],
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, key: const Key('student.error'), style: TextStyle(color: theme.colorScheme.error)),
              ],
              if (!_adding) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    key: const Key('student.delete'),
                    style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                    icon: const Icon(Icons.delete_outline),
                    label: Text(l10n.studentsDelete),
                    onPressed: _busy ? null : _delete,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(
          key: const Key('student.save'),
          onPressed: _busy ? null : _save,
          child: Text(_adding ? l10n.studentsAdd : l10n.save),
        ),
      ],
    );
  }
}

/// «مجاميع العملي» of one student in a stage: their group in every course
/// that has groups, each changeable on its own, and «المجموعة نفسها في كل
/// المواد» to set one name everywhere. With groups made per section, those of
/// [section] are offered (and labelled with their section). Used to add,
/// edit and transfer a student. Each course gets its own line for its name,
/// so long names neither get cut nor run into the field above.
class GroupChooser extends StatelessWidget {
  const GroupChooser({
    super.key,
    required this.courses,
    required this.groups,
    required this.wanted,
    required this.section,
    required this.enabled,
    required this.onChanged,
    this.showMissing = false,
    this.note,
    this.keyPrefix = 'student.groups',
  });

  final List<Course> courses;

  /// The stage's groups (null while loading).
  final StudentGroups? groups;
  final Map<String, String> wanted;
  final String section;
  final bool enabled;
  final void Function(String courseId, String? groupId) onChanged;

  /// Flag courses where the student is in no group now (editing).
  final bool showMissing;
  final String? note;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final g = groups;
    if (g == null) {
      return const Padding(padding: EdgeInsets.all(12), child: Center(child: CircularProgressIndicator()));
    }
    final withGroups = [for (final c in courses) if (g.byCourse.containsKey(c.id)) c];
    if (withGroups.isEmpty) return const SizedBox.shrink();
    final names = g.namesFor(section);
    String sectionOfName(String name) {
      for (final list in g.byCourse.values) {
        for (final x in list) {
          if (x.name == name && x.section.isNotEmpty) return x.section;
        }
      }
      return '';
    }

    String nameLabel(String name, String groupSection) =>
        groupSection.isEmpty ? l10n.groupLabel(name) : l10n.groupInSection(name, groupSection);
    // The name every course is set to, if they all agree.
    final common = {for (final c in withGroups) g.byCourse[c.id]!.where((x) => x.id == wanted[c.id]).firstOrNull?.name};
    const dense = InputDecoration(isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Text(l10n.studentsGroupsTitle, style: theme.textTheme.titleSmall),
        if (withGroups.length > 1 && names.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(l10n.studentsGroupsAll, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          DropdownButtonFormField<String>(
            key: ValueKey('$keyPrefix.all.${common.length == 1 ? common.first ?? '' : ''}'),
            initialValue: common.length == 1 && names.contains(common.first) ? common.first : null,
            isExpanded: true,
            decoration: dense.copyWith(
              hintText: l10n.studentsGroupsChoose,
              helperText: l10n.studentsGroupsAllHelp,
              helperMaxLines: 3,
            ),
            items: [
              for (final n in names) DropdownMenuItem(value: n, child: Text(nameLabel(n, sectionOfName(n)))),
            ],
            onChanged: !enabled
                ? null
                : (n) {
                    if (n == null) return;
                    for (final c in withGroups) {
                      final id = g.groupNamed(c.id, n);
                      if (id != null) onChanged(c.id, id);
                    }
                  },
          ),
        ],
        for (final c in withGroups) ...[
          const SizedBox(height: 12),
          Text(
            c.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          DropdownButtonFormField<String?>(
            key: ValueKey('$keyPrefix.${c.id}.${wanted[c.id]}'),
            initialValue: wanted[c.id],
            isExpanded: true,
            decoration: dense.copyWith(
              helperText: wanted[c.id] != null
                  ? null
                  : showMissing && !g.current.containsKey(c.id)
                      ? l10n.studentsGroupsMissing
                      : g.bySection && section.isNotEmpty
                          ? l10n.studentsGroupsPickInSection(section)
                          : null,
              helperMaxLines: 2,
              helperStyle: TextStyle(color: theme.colorScheme.error),
            ),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.studentsNoGroup)),
              for (final x in _ordered(g.byCourse[c.id]!))
                DropdownMenuItem(
                  value: x.id,
                  child: Text('${nameLabel(x.name, x.section)} (${x.studentIds.length})', overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: enabled ? (v) => onChanged(c.id, v) : null,
          ),
        ],
        if (note != null) ...[
          const SizedBox(height: 8),
          Text(note!, style: theme.textTheme.bodySmall),
        ],
      ],
    );
  }

  /// The groups of the chosen section first.
  List<PracticalGroup> _ordered(List<PracticalGroup> list) {
    if (section.isEmpty) return list;
    return [
      ...list.where((x) => x.section == section),
      ...list.where((x) => x.section != section),
    ];
  }
}

/// «نقل إلى مرحلة أخرى»: e.g. a hosted student from the evening study to
/// the morning one, with their absences, leaves and practical groups
/// ([StudentsRepository.transfer]). For whoever manages both stages.
class TransferDialog extends ConsumerStatefulWidget {
  const TransferDialog({super.key, required this.student});

  final Student student;

  @override
  ConsumerState<TransferDialog> createState() => _TransferDialogState();
}

class _TransferDialogState extends ConsumerState<TransferDialog> {
  StageRef? _to;
  String _section = '';
  final _groups = <String, String>{};
  bool _busy = false;

  Future<void> _transfer(StageRef to) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final notCarried = await ref.read(studentsRepositoryProvider).transfer(
            widget.student,
            to: to,
            section: _section,
            groupIds: _groups.values.toList(),
            actor: ref.read(signedInUserProvider).id,
          );
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.pop(context, true);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text([
            l10n.transferDone(widget.student.fullName, l10n.stage(to)),
            if (notCarried.isNotEmpty) l10n.transferNotCarried(notCarried.join('، ')),
          ].join('\n')),
        ));
    } on Object catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final from = widget.student.stage;
    final stages = [for (final s in ref.watch(permissionsProvider).manageableStages) if (s != from) s];
    // The same level in the other study first (evening → morning).
    final to = _to ??
        stages.where((s) => s.level == from.level).firstOrNull ??
        stages.firstOrNull;
    final students = to == null ? const <Student>[] : ref.watch(stageStudentsProvider(to.id)).value ?? const <Student>[];
    final sections = {for (final s in students) if (s.section.isNotEmpty) s.section}.toList()..sort();
    final courses = to == null ? const <Course>[] : ref.watch(stageCoursesProvider(to.id)).value ?? const <Course>[];
    final stageGroups = to == null ? null : ref.watch(stageGroupsProvider(to.id)).value;
    final groups = stageGroups == null ? null : StudentGroups.of(widget.student.id, stageGroups);
    const gap = SizedBox(height: 12);
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      title: Text(l10n.transferTitle),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(widget.student.fullName, style: theme.textTheme.titleSmall),
              Text(l10n.transferFrom(l10n.stage(from)), style: theme.textTheme.bodySmall),
              gap,
              DropdownButtonFormField<StageRef>(
                key: const Key('transfer.stage'),
                initialValue: to,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.transferTo),
                items: [for (final s in stages) DropdownMenuItem(value: s, child: Text(l10n.stage(s)))],
                onChanged: _busy
                    ? null
                    : (s) => setState(() {
                          _to = s;
                          _section = '';
                          _groups.clear();
                        }),
              ),
              if (sections.isNotEmpty) ...[
                gap,
                DropdownButtonFormField<String>(
                  key: ValueKey('transfer.section.${to?.id}'),
                  initialValue: sections.contains(_section) ? _section : '',
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l10n.fieldSection),
                  items: [
                    DropdownMenuItem(value: '', child: Text(l10n.studentsNoSection)),
                    for (final s in sections) DropdownMenuItem(value: s, child: Text(l10n.sectionLabel(s))),
                  ],
                  onChanged: _busy
                      ? null
                      : (v) => setState(() {
                            _section = v ?? '';
                            if (groups != null) {
                              final kept = groups.keepInSection(_groups, _section);
                              _groups
                                ..clear()
                                ..addAll(kept);
                            }
                          }),
                ),
              ],
              GroupChooser(
                courses: courses,
                groups: groups,
                wanted: _groups,
                section: _section,
                enabled: !_busy,
                keyPrefix: 'transfer.groups',
                onChanged: (courseId, groupId) => setState(() {
                  if (groupId == null) {
                    _groups.remove(courseId);
                  } else {
                    _groups[courseId] = groupId;
                  }
                }),
              ),
              const SizedBox(height: 8),
              Text(l10n.transferHelp, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(
          key: const Key('transfer.confirm'),
          onPressed: _busy || to == null ? null : () => _transfer(to),
          child: Text(l10n.transferAction),
        ),
      ],
    );
  }
}
