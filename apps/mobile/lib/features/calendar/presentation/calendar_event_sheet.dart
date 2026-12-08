import 'dart:async';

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

/// Monochrome modal bottom sheet for creating or editing a personal Calendar event.
class CalendarEventSheet extends ConsumerStatefulWidget {
  const CalendarEventSheet({
    super.key,
    required this.initialDateIso,
    this.existing,
  });

  final String initialDateIso;
  final CalendarEvent? existing;

  @override
  ConsumerState<CalendarEventSheet> createState() => _CalendarEventSheetState();
}

class _CalendarEventSheetState extends ConsumerState<CalendarEventSheet> {
  static const _categories = [
    'Worship',
    'Bible Study',
    'Fellowship',
    'Retreat',
    'Personal',
  ];

  late final TextEditingController _titleController;
  late final TextEditingController _notesController;
  late String _category;
  late String _dateIso;
  int? _startMinutes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _notesController = TextEditingController(text: e?.notes ?? '');
    _category = e?.category ?? 'Personal';
    _dateIso = e?.dateIso ?? widget.initialDateIso;
    _startMinutes = e?.startMinutes;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final initial = PrayerScheduleEngine.parseDateIso(_dateIso);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020, 1, 1),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked != null && mounted) {
      setState(() => _dateIso = PrayerScheduleEngine.formatDateIso(picked));
    }
  }

  Future<void> _pickTime() async {
    final current = _startMinutes ?? 540;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked != null && mounted) {
      setState(() => _startMinutes = picked.hour * 60 + picked.minute);
    }
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    setState(() => _saving = true);
    try {
      final uid = ref.read(activeUserIdProvider);
      await ref
          .read(calendarRepositoryProvider)
          .saveEvent(
            userId: uid,
            existingId: widget.existing?.id,
            title: title,
            category: _category,
            dateIso: _dateIso,
            startMinutes: _startMinutes,
            notes: _notesController.text.trim(),
          );
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final existing = widget.existing;
    if (existing == null) return;
    final uid = ref.read(activeUserIdProvider);
    await ref
        .read(calendarRepositoryProvider)
        .deleteEvent(userId: uid, eventId: existing.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        QavahSpacing.gutterXl,
        QavahSpacing.gutterLg,
        QavahSpacing.gutterXl,
        QavahSpacing.gutterXl + bottomInset,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.existing == null ? 'New calendar event' : 'Edit event',
                  style: QavahTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              if (widget.existing != null)
                IconButton(
                  onPressed: () => unawaited(_delete()),
                  tooltip: 'Delete event',
                  icon: Icon(Icons.delete_outline, color: colors.onSurface),
                ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Title',
              hintText: 'e.g. Evening Bible study',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Text(
            'Category',
            style: QavahTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Wrap(
            spacing: QavahSpacing.gutterXs,
            runSpacing: QavahSpacing.gutterXs,
            children: [
              for (final cat in _categories)
                QavahChip(
                  label: cat,
                  selected: _category == cat,
                  onTap: () => setState(() => _category = cat),
                ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Wrap(
            spacing: QavahSpacing.gutterSm,
            runSpacing: QavahSpacing.gutterSm,
            children: [
              QavahPillButton(
                label: _dateIso,
                icon: Icons.calendar_today_outlined,
                variant: QavahPillButtonVariant.secondary,
                compact: true,
                onPressed: _pickDate,
              ),
              QavahPillButton(
                label: _startMinutes == null
                    ? 'Add time (optional)'
                    : PrayerScheduleEngine.formatMinutesOfDay(_startMinutes!),
                icon: Icons.schedule,
                variant: QavahPillButtonVariant.secondary,
                compact: true,
                onPressed: _pickTime,
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _notesController,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Notes (optional)',
              hintText: 'Location, scripture focus, or preparation notes',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          QavahPillButton(
            label: widget.existing == null ? 'Save event' : 'Update event',
            expanded: true,
            loading: _saving,
            onPressed: () => unawaited(_save()),
          ),
        ],
      ),
    );
  }
}
