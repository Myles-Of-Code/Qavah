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

/// Monochrome bottom sheet for creating or editing a Prayer session with full
/// recurrence rules, optional end date, and unified reminder lead/sound settings.
Future<void> showPrayerEditorSheet(BuildContext context, {Prayer? existing}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _PrayerEditorSheet(existing: existing),
  );
}

class _PrayerEditorSheet extends ConsumerStatefulWidget {
  const _PrayerEditorSheet({this.existing});

  final Prayer? existing;

  @override
  ConsumerState<_PrayerEditorSheet> createState() => _PrayerEditorSheetState();
}

class _PrayerEditorSheetState extends ConsumerState<_PrayerEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late TimeOfDay _time;
  late String _recurrence;
  String? _endDateIso;
  late int _reminderMinutes;
  late String _soundKey;
  late bool _reminderEnabled;
  bool _saving = false;

  static const List<({String value, String label})> _recurrences = [
    (value: 'daily', label: 'Daily'),
    (value: 'weekdays', label: 'Weekdays'),
    (value: 'weekends', label: 'Weekends'),
    (value: 'weekly', label: 'Weekly'),
    (value: 'once', label: 'Once'),
  ];

  static const List<({String key, String label})> _sounds = [
    (key: 'gentle_chime', label: 'Gentle Chime'),
    (key: 'soft_harp', label: 'Soft Harp'),
    (key: 'still_waters', label: 'Still Waters'),
    (key: 'morning_bell', label: 'Morning Bell'),
  ];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _descController = TextEditingController(text: e?.description ?? '');
    final mins = e?.timeOfDayMinutes ?? 7 * 60;
    _time = TimeOfDay(hour: mins ~/ 60, minute: mins % 60);
    _recurrence = e?.recurrenceRule ?? 'daily';
    _endDateIso = e?.recurrenceEndDateIso;
    _reminderMinutes = e?.reminderMinutesBefore ?? 10;
    _soundKey = e?.soundKey ?? 'gentle_chime';
    _reminderEnabled = e?.reminderEnabled ?? true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) {
      setState(() => _time = picked);
    }
  }

  Future<void> _pickEndDate() async {
    final initial =
        PrayerScheduleEngine.parseDateIso(_endDateIso) ??
        DateTime.now().add(const Duration(days: 30));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );
    if (picked != null) {
      setState(() => _endDateIso = PrayerScheduleEngine.formatDateIso(picked));
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      final uid = ref.read(activeUserIdProvider);
      await ref
          .read(prayerRepositoryProvider)
          .savePrayer(
            userId: uid,
            existingId: widget.existing?.id,
            title: _titleController.text,
            description: _descController.text,
            timeOfDayMinutes: _time.hour * 60 + _time.minute,
            recurrenceRule: _recurrence,
            recurrenceEndDateIso: _recurrence == 'once' ? null : _endDateIso,
            reminderMinutesBefore: _reminderMinutes,
            soundKey: _soundKey,
            reminderEnabled: _reminderEnabled,
          );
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
                    ? 'Add prayer watch'
                    : 'Edit prayer watch',
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterLg),
              TextFormField(
                key: const Key('prayer_title_input'),
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Prayer name',
                  hintText: 'e.g., Dawn Watch, Midday Intercession',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Enter a prayer name.'
                    : null,
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              TextFormField(
                key: const Key('prayer_desc_input'),
                controller: _descController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes or Scripture focus (optional)',
                  hintText: 'e.g., Psalm 91 & family petitions',
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterLg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.schedule, size: 18),
                      label: Text(
                        PrayerScheduleEngine.formatMinutesOfDay(
                          _time.hour * 60 + _time.minute,
                        ),
                        style: QavahTypography.tabular(QavahTypography.labelLg),
                      ),
                    ),
                  ),
                  if (_recurrence != 'once') ...[
                    const SizedBox(width: QavahSpacing.gutterSm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickEndDate,
                        icon: const Icon(Icons.event_outlined, size: 18),
                        label: Text(
                          _endDateIso ?? 'No end date',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: QavahTypography.tabular(
                            QavahTypography.labelSm,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                'Repeat',
                style: QavahTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterSm),
              Wrap(
                spacing: QavahSpacing.gutterXs,
                runSpacing: QavahSpacing.gutterXs,
                children: [
                  for (final r in _recurrences)
                    QavahChip(
                      label: r.label,
                      selected: _recurrence == r.value,
                      onTap: () => setState(() => _recurrence = r.value),
                    ),
                ],
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Unified prayer reminder',
                  style: QavahTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                subtitle: Text(
                  'Schedules a single alert $_reminderMinutes min before (OS alarm wired in Phase 5).',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                value: _reminderEnabled,
                onChanged: (v) => setState(() => _reminderEnabled = v),
              ),
              if (_reminderEnabled) ...[
                Wrap(
                  spacing: QavahSpacing.gutterXs,
                  runSpacing: QavahSpacing.gutterXs,
                  children: [
                    for (final mins in [0, 5, 10, 15, 30])
                      QavahChip(
                        label: mins == 0 ? 'At time' : '$mins min before',
                        selected: _reminderMinutes == mins,
                        onTap: () => setState(() => _reminderMinutes = mins),
                      ),
                  ],
                ),
                const SizedBox(height: QavahSpacing.gutterSm),
                Wrap(
                  spacing: QavahSpacing.gutterXs,
                  runSpacing: QavahSpacing.gutterXs,
                  children: [
                    for (final s in _sounds)
                      QavahChip(
                        label: s.label,
                        selected: _soundKey == s.key,
                        onTap: () => setState(() => _soundKey = s.key),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: QavahSpacing.gutterXl),
              QavahPillButton(
                key: const Key('save_prayer_button'),
                label: widget.existing == null
                    ? 'Save prayer'
                    : 'Update series',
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
