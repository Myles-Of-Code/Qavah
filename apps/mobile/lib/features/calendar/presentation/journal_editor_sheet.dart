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

/// Monochrome bottom sheet for writing and editing Private Journal reflections,
/// with optional links to a Prayer, Fasting Plan, or Scripture Reference.
class JournalEditorSheet extends ConsumerStatefulWidget {
  const JournalEditorSheet({
    super.key,
    required this.initialDateIso,
    this.existing,
  });

  final String initialDateIso;
  final JournalEntry? existing;

  @override
  ConsumerState<JournalEditorSheet> createState() => _JournalEditorSheetState();
}

class _JournalEditorSheetState extends ConsumerState<JournalEditorSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late final TextEditingController _scriptureController;
  late String _entryDateIso;
  String? _linkedPrayerId;
  String? _linkedFastingPlanId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _bodyController = TextEditingController(text: e?.body ?? '');
    _scriptureController = TextEditingController(
      text: e?.linkedScriptureRef ?? '',
    );
    _entryDateIso = e?.entryDateIso ?? widget.initialDateIso;
    _linkedPrayerId = e?.linkedPrayerId;
    _linkedFastingPlanId = e?.linkedFastingPlanId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _scriptureController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final initial = PrayerScheduleEngine.parseDateIso(_entryDateIso);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020, 1, 1),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked != null && mounted) {
      setState(
        () => _entryDateIso = PrayerScheduleEngine.formatDateIso(picked),
      );
    }
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    if (title.isEmpty && body.isEmpty) return;

    setState(() => _saving = true);
    try {
      final uid = ref.read(activeUserIdProvider);
      final settings = ref.read(userSettingsProvider).value;
      final cloudSync = settings?.journalCloudSyncOptIn ?? false;

      await ref
          .read(journalRepositoryProvider)
          .saveEntry(
            userId: uid,
            existingId: widget.existing?.id,
            title: title.isEmpty ? 'Reflection ($_entryDateIso)' : title,
            body: body,
            entryDateIso: _entryDateIso,
            linkedPrayerId: _linkedPrayerId,
            linkedFastingPlanId: _linkedFastingPlanId,
            linkedScriptureRef: _scriptureController.text.trim().isEmpty
                ? null
                : _scriptureController.text.trim(),
            cloudSyncOptIn: cloudSync,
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
    final settings = ref.read(userSettingsProvider).value;
    await ref
        .read(journalRepositoryProvider)
        .deleteEntry(
          userId: uid,
          entryId: existing.id,
          cloudSyncOptIn: settings?.journalCloudSyncOptIn ?? false,
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final prayers = ref.watch(prayersStreamProvider).value ?? const <Prayer>[];
    final fasts =
        ref.watch(fastingPlansStreamProvider).value ?? const <FastingPlan>[];
    final settings = ref.watch(userSettingsProvider).value;
    final cloudSync = settings?.journalCloudSyncOptIn ?? false;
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
                  widget.existing == null
                      ? 'New reflection'
                      : 'Edit reflection',
                  style: QavahTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              if (widget.existing != null)
                IconButton(
                  onPressed: () => unawaited(_delete()),
                  tooltip: 'Delete entry',
                  icon: Icon(Icons.delete_outline, color: colors.onSurface),
                ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Wrap(
            spacing: QavahSpacing.gutterSm,
            runSpacing: QavahSpacing.gutterXs,
            children: [
              QavahChip(
                label: cloudSync
                    ? 'Private · Local + Cloud Backup'
                    : 'Private · Stored on device only',
                icon: Icons.lock_outline,
              ),
              QavahChip(
                label: _entryDateIso,
                icon: Icons.calendar_today_outlined,
                onTap: _pickDate,
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Title',
              hintText: 'What is God teaching you today?',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _bodyController,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Reflection',
              alignLabelWithHint: true,
              hintText: 'Write freely in stillness…',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _scriptureController,
            decoration: const InputDecoration(
              labelText: 'Linked Scripture (optional)',
              hintText: 'e.g. Isaiah 40:31',
            ),
          ),
          if (prayers.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterMd),
            Text(
              'Link to prayer (optional)',
              style: QavahTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterXs),
            Wrap(
              spacing: QavahSpacing.gutterXs,
              runSpacing: QavahSpacing.gutterXs,
              children: [
                for (final p in prayers)
                  QavahChip(
                    label: p.title,
                    selected: _linkedPrayerId == p.id,
                    onTap: () => setState(() {
                      _linkedPrayerId = _linkedPrayerId == p.id ? null : p.id;
                    }),
                  ),
              ],
            ),
          ],
          if (fasts.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterMd),
            Text(
              'Link to fasting plan (optional)',
              style: QavahTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterXs),
            Wrap(
              spacing: QavahSpacing.gutterXs,
              runSpacing: QavahSpacing.gutterXs,
              children: [
                for (final f in fasts)
                  QavahChip(
                    label: f.title,
                    selected: _linkedFastingPlanId == f.id,
                    onTap: () => setState(() {
                      _linkedFastingPlanId = _linkedFastingPlanId == f.id
                          ? null
                          : f.id;
                    }),
                  ),
              ],
            ),
          ],
          const SizedBox(height: QavahSpacing.gutterLg),
          QavahPillButton(
            label: widget.existing == null
                ? 'Save reflection'
                : 'Update reflection',
            expanded: true,
            loading: _saving,
            onPressed: () => unawaited(_save()),
          ),
        ],
      ),
    );
  }
}
