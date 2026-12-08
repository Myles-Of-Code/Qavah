import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';

/// Monochrome bottom sheet for creating or editing a Fasting plan with theme
/// selection and explicit destructive-change warnings when narrowing dates.
Future<void> showFastingEditorSheet(
  BuildContext context, {
  FastingPlan? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _FastingEditorSheet(existing: existing),
  );
}

class _FastingEditorSheet extends ConsumerStatefulWidget {
  const _FastingEditorSheet({this.existing});

  final FastingPlan? existing;

  @override
  ConsumerState<_FastingEditorSheet> createState() =>
      _FastingEditorSheetState();
}

class _FastingEditorSheetState extends ConsumerState<_FastingEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _notesController;
  late String _fastingType;
  String? _themeKey;
  late DateTime _startDate;
  late DateTime _endDate;
  bool _saving = false;

  static const List<String> _types = [
    'Daniel Fast',
    'Sunrise to Sunset',
    'Partial Fast',
    'Water Fast',
    'Media & Focus Fast',
  ];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _notesController = TextEditingController(text: e?.notes ?? '');
    _fastingType = e?.fastingType ?? _types.first;
    _themeKey = e?.themeKey ?? FastingPlanEngine.curatedThemes.first.key;
    final today = DateTime.now();
    _startDate =
        PrayerScheduleEngine.parseDateIso(e?.startDateIso) ??
        DateTime(today.year, today.month, today.day);
    _endDate =
        PrayerScheduleEngine.parseDateIso(e?.endDateIso) ??
        _startDate.add(const Duration(days: 6));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
        if (_endDate.isBefore(_startDate)) {
          _endDate = _startDate;
        }
      } else {
        _endDate = picked.isBefore(_startDate) ? _startDate : picked;
      }
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final startIso = PrayerScheduleEngine.formatDateIso(_startDate);
    final endIso = PrayerScheduleEngine.formatDateIso(_endDate);
    final repo = ref.read(fastingRepositoryProvider);
    final uid = ref.read(activeUserIdProvider);

    // Explicit destructive date-narrowing guard (handover & Section 6.5)
    if (widget.existing != null) {
      final impact = await repo.inspectDateEditImpact(
        fastingPlanId: widget.existing!.id,
        newStartDateIso: startIso,
        newEndDateIso: endIso,
      );
      if (impact.requiresDestructiveWarning && mounted) {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Remove out-of-range fasting days?'),
            content: Text(
              'Changing this date range will remove '
              '${impact.droppedDatesWithUserNotes.length} day(s) that contain '
              'your check-ins or personal notes. Days still inside the new '
              'range will be preserved.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Update dates'),
              ),
            ],
          ),
        );
        if (confirmed != true) return;
      }
    }

    setState(() => _saving = true);
    try {
      if (widget.existing == null) {
        await repo.createPlan(
          userId: uid,
          title: _titleController.text,
          fastingType: _fastingType,
          themeKey: _themeKey,
          startDateIso: startIso,
          endDateIso: endIso,
          notes: _notesController.text,
        );
      } else {
        await repo.updatePlan(
          userId: uid,
          planId: widget.existing!.id,
          title: _titleController.text,
          fastingType: _fastingType,
          themeKey: _themeKey,
          startDateIso: startIso,
          endDateIso: endIso,
          notes: _notesController.text,
        );
      }
      if (mounted) {
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final dayCount = _endDate.difference(_startDate).inDays + 1;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        QavahSpacing.pageMargin,
        QavahSpacing.gutterLg,
        QavahSpacing.pageMargin,
        bottomInset + QavahSpacing.gutterXl,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.existing == null
                    ? 'New fasting plan'
                    : 'Edit fasting plan',
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterLg),
              TextFormField(
                key: const Key('fasting_title_input'),
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Plan name',
                  hintText: 'e.g., 7-Day Daniel Fast',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Enter a fasting plan name.'
                    : null,
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                'Fasting type',
                style: QavahTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterSm),
              Wrap(
                spacing: QavahSpacing.gutterXs,
                runSpacing: QavahSpacing.gutterXs,
                children: [
                  for (final t in _types)
                    QavahChip(
                      label: t,
                      selected: _fastingType == t,
                      onTap: () => setState(() => _fastingType = t),
                    ),
                ],
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                'Theme (verified KJV Scripture focus)',
                style: QavahTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterSm),
              Wrap(
                spacing: QavahSpacing.gutterXs,
                runSpacing: QavahSpacing.gutterXs,
                children: [
                  for (final theme in FastingPlanEngine.curatedThemes)
                    QavahChip(
                      label: theme.name,
                      selected: _themeKey == theme.key,
                      onTap: () => setState(() => _themeKey = theme.key),
                    ),
                ],
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _pickDate(isStart: true),
                      child: Text(
                        'Start: ${PrayerScheduleEngine.formatDateIso(_startDate)}',
                        style: QavahTypography.tabular(QavahTypography.labelSm),
                      ),
                    ),
                  ),
                  const SizedBox(width: QavahSpacing.gutterSm),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _pickDate(isStart: false),
                      child: Text(
                        'End: ${PrayerScheduleEngine.formatDateIso(_endDate)}',
                        style: QavahTypography.tabular(QavahTypography.labelSm),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: QavahSpacing.gutterXs),
              Text(
                '$dayCount day(s) scheduled',
                style: QavahTypography.tabular(
                  QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Personal intention (optional)',
                  hintText: 'Prayer focus or guidance for this season',
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterXl),
              QavahPillButton(
                key: const Key('save_fasting_button'),
                label: widget.existing == null ? 'Create fast' : 'Save changes',
                expanded: true,
                loading: _saving,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
