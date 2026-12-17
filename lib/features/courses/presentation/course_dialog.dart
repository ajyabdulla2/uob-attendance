import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/stage_ref.dart';
import '../../../core/utils/arabic_text.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_providers.dart';
import '../application/courses_providers.dart';
import '../data/courses_repository.dart';
import '../domain/course.dart';

/// Add a course to [stage] ([course] null) or edit [course] (طلب القسم:
/// إضافة مادة أو تعديل معلوماتها لربطها). Admins only, like the import.
/// The code is the document's key, so it is fixed when editing.
class CourseDialog extends ConsumerStatefulWidget {
  const CourseDialog({super.key, required this.stage, this.course});

  final StageRef stage;
  final Course? course;

  @override
  ConsumerState<CourseDialog> createState() => _CourseDialogState();
}

class _CourseDialogState extends ConsumerState<CourseDialog> {
  late final _code = TextEditingController(text: widget.course?.code ?? '');
  late final _name = TextEditingController(text: widget.course?.name ?? '');
  late final _units = TextEditingController(text: '${widget.course?.units ?? 2}');
  late int _semester = widget.course?.semester ?? 1;
  late bool _practical = widget.course?.hasPractical ?? true;
  bool _bothShifts = false;
  bool _busy = false;
  String? _error;

  bool get _adding => widget.course == null;

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    _units.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final units = int.tryParse(ArabicText.normalizeDigits(_units.text.trim()));
    if (_code.text.trim().isEmpty || _name.text.trim().isEmpty) {
      setState(() => _error = l10n.courseFormRequired);
      return;
    }
    if (units == null || units < 1 || units > 20) {
      setState(() => _error = l10n.courseFormUnits);
      return;
    }
    final course = Course(
      code: _code.text,
      name: _name.text,
      stage: widget.stage,
      semester: _semester,
      units: units,
      hasPractical: _practical,
    );
    final repo = ref.read(coursesRepositoryProvider);
    final actor = ref.read(signedInUserProvider).id;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (_adding) {
        await repo.add(course, actor: actor, bothShifts: _bothShifts);
      } else {
        await repo.update(widget.course!, course, actor: actor);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
      showSnack(context, _adding ? l10n.courseAdded(course.name) : l10n.courseSaved);
    } on CourseExists catch (e) {
      if (mounted) {
        setState(() => _error = l10n.courseExists(bidiIsolate(e.existing.code), e.existing.name, l10n.stage(e.existing.stage)));
      }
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
    const gap = SizedBox(height: 12);
    final droppingPractical = !_adding && widget.course!.hasPractical && !_practical;
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      title: Text(_adding ? l10n.courseAdd : l10n.courseEdit),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.stage(widget.stage), style: theme.textTheme.bodySmall),
              gap,
              TextField(
                key: const Key('course.code'),
                controller: _code,
                enabled: _adding && !_busy,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(
                  labelText: l10n.courseFormCode,
                  helperText: _adding ? l10n.courseFormCodeHelp : l10n.courseFormCodeFixed,
                  helperMaxLines: 3,
                ),
              ),
              gap,
              TextField(
                key: const Key('course.name'),
                controller: _name,
                enabled: !_busy,
                decoration: InputDecoration(labelText: l10n.courseFormName),
              ),
              gap,
              TextField(
                key: const Key('course.units'),
                controller: _units,
                enabled: !_busy,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l10n.courseFormUnitsLabel),
              ),
              gap,
              DropdownButtonFormField<int>(
                key: const Key('course.semester'),
                initialValue: _semester,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.courseFormSemester),
                items: [
                  DropdownMenuItem(value: 1, child: Text(l10n.courseFormSemester1)),
                  DropdownMenuItem(value: 2, child: Text(l10n.courseFormSemester2)),
                  DropdownMenuItem(value: 0, child: Text(l10n.courseFormSemesterAnnual)),
                ],
                onChanged: _busy ? null : (v) => setState(() => _semester = v ?? 1),
              ),
              SwitchListTile(
                key: const Key('course.practical'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.courseFormPractical),
                subtitle: droppingPractical ? Text(l10n.courseFormPracticalOff, style: TextStyle(color: theme.colorScheme.error)) : null,
                value: _practical,
                onChanged: _busy ? null : (v) => setState(() => _practical = v),
              ),
              if (_adding)
                CheckboxListTile(
                  key: const Key('course.bothShifts'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(l10n.courseFormBothShifts),
                  value: _bothShifts,
                  onChanged: _busy ? null : (v) => setState(() => _bothShifts = v ?? false),
                ),
              if (_error != null) ...[
                gap,
                Text(_error!, key: const Key('course.error'), style: TextStyle(color: theme.colorScheme.error)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(
          key: const Key('course.save'),
          onPressed: _busy ? null : _save,
          child: Text(_adding ? l10n.courseAdd : l10n.save),
        ),
      ],
    );
  }
}
