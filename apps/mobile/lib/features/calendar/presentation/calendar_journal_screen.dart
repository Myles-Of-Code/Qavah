import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/native/qavah_haptics.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';
import 'package:qavah_mobile/features/calendar/presentation/calendar_event_sheet.dart';
import 'package:qavah_mobile/features/calendar/presentation/journal_editor_sheet.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';
import 'package:share_plus/share_plus.dart';

/// Calendar & Private Journal screen matching `calendar_journal/code.html`.
class CalendarJournalScreen extends ConsumerStatefulWidget {
  const CalendarJournalScreen({super.key});

  @override
  ConsumerState<CalendarJournalScreen> createState() =>
      _CalendarJournalScreenState();
}

class _CalendarJournalScreenState extends ConsumerState<CalendarJournalScreen> {
  int _calendarMode = 0; // 0 = Week, 1 = Month
  DateTime _selectedDate = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _monthTitle(DateTime dt) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[dt.month - 1]} ${dt.year}';
  }

  List<String> _weekdayLabels(int firstDayOfWeek) {
    if (firstDayOfWeek == 7) {
      return const ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    }
    return const ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  }

  DateTime _startOfWeek(DateTime date, int firstDayOfWeek) {
    final normalized = DateTime(date.year, date.month, date.day);
    final diff = (normalized.weekday - firstDayOfWeek + 7) % 7;
    return normalized.subtract(Duration(days: diff));
  }

  List<DateTime> _buildWeekDates(int firstDayOfWeek) {
    final start = _startOfWeek(_selectedDate, firstDayOfWeek);
    return List.generate(7, (i) => start.add(Duration(days: i)));
  }

  List<DateTime> _buildMonthGridDates(int firstDayOfWeek) {
    final firstOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    final gridStart = _startOfWeek(firstOfMonth, firstDayOfWeek);
    return List.generate(42, (i) => gridStart.add(Duration(days: i)));
  }

  void _stepPeriod(int delta) {
    setState(() {
      if (_calendarMode == 0) {
        _selectedDate = _selectedDate.add(Duration(days: 7 * delta));
      } else {
        _selectedDate = DateTime(
          _selectedDate.year,
          _selectedDate.month + delta,
          1,
        );
      }
    });
  }

  void _jumpToday() {
    final now = DateTime.now();
    setState(() {
      _selectedDate = DateTime(now.year, now.month, now.day);
    });
  }

  Future<void> _openEventSheet({CalendarEvent? existing}) async {
    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => CalendarEventSheet(
        initialDateIso: PrayerScheduleEngine.formatDateIso(_selectedDate),
        existing: existing,
      ),
    );
  }

  Future<void> _openJournalSheet({JournalEntry? existing}) async {
    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => JournalEditorSheet(
        initialDateIso: PrayerScheduleEngine.formatDateIso(_selectedDate),
        existing: existing,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final settings = ref.watch(userSettingsProvider).value;
    final firstDayOfWeek = settings?.firstDayOfWeek ?? 1;
    final cloudSync = settings?.journalCloudSyncOptIn ?? false;
    final biometricLockEnabled = settings?.biometricJournalLock ?? false;
    final journalUnlocked = ref.watch(journalUnlockedProvider);
    final isJournalLocked = biometricLockEnabled && !journalUnlocked;

    final prayers = ref.watch(prayersStreamProvider).value ?? const <Prayer>[];
    final exceptions =
        ref.watch(prayerExceptionsStreamProvider).value ??
        const <PrayerException>[];
    final fastingPlans =
        ref.watch(fastingPlansStreamProvider).value ?? const <FastingPlan>[];
    final calendarEvents =
        ref.watch(calendarEventsStreamProvider).value ??
        const <CalendarEvent>[];
    final meditations =
        ref.watch(meditationsStreamProvider).value ?? const <Meditation>[];
    final journalEntries =
        ref.watch(journalEntriesStreamProvider(_searchQuery)).value ??
        const <JournalEntry>[];

    final prayerById = {for (final p in prayers) p.id: p};
    final fastById = {for (final f in fastingPlans) f.id: f};
    final prayerSpecs = prayers.map(PrayerRepository.toSpec).toList();
    final exceptionSpecs = exceptions
        .map(PrayerRepository.toExceptionSpec)
        .toList();

    final selectedIso = PrayerScheduleEngine.formatDateIso(_selectedDate);
    final todayIso = PrayerScheduleEngine.formatDateIso(DateTime.now());

    bool hasActivity(DateTime day) {
      final iso = PrayerScheduleEngine.formatDateIso(day);
      if (calendarEvents.any((e) => e.dateIso == iso)) return true;
      if (fastingPlans.any(
        (f) =>
            iso.compareTo(f.startDateIso) >= 0 &&
            iso.compareTo(f.endDateIso) <= 0,
      )) {
        return true;
      }
      final dayOccurrences = PrayerScheduleEngine.occurrencesForDate(
        date: day,
        prayers: prayerSpecs,
        exceptions: exceptionSpecs,
        completedPrayerIdsOnDate: const <String>{},
      );
      return dayOccurrences.isNotEmpty;
    }

    final dayPrayers = PrayerScheduleEngine.occurrencesForDate(
      date: _selectedDate,
      prayers: prayerSpecs,
      exceptions: exceptionSpecs,
      completedPrayerIdsOnDate: const <String>{},
    );

    final dayFasts = fastingPlans
        .where(
          (f) =>
              selectedIso.compareTo(f.startDateIso) >= 0 &&
              selectedIso.compareTo(f.endDateIso) <= 0,
        )
        .toList();

    final dayEvents = calendarEvents
        .where((e) => e.dateIso == selectedIso)
        .toList();

    final gridDates = _calendarMode == 0
        ? _buildWeekDates(firstDayOfWeek)
        : _buildMonthGridDates(firstDayOfWeek);
    final weekdayHeaders = _weekdayLabels(firstDayOfWeek);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        QavahSpacing.pageMargin,
        QavahSpacing.gutterSm,
        QavahSpacing.pageMargin,
        QavahSpacing.bottomNavClearance,
      ),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: QavahSpacing.maxMobileContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Calendar & Journal',
                  style: QavahTypography.displayLgMobile.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: QavahSpacing.gutterMd),

                // Week / Month Segmented Toggle
                QavahSegmentedTabs(
                  key: const Key('calendar_mode_tabs'),
                  labels: const ['Week', 'Month'],
                  selectedIndex: _calendarMode,
                  onSelected: (index) => setState(() => _calendarMode = index),
                ),
                const SizedBox(height: QavahSpacing.gutterMd),

                // Interactive Calendar Card
                QavahCard(
                  padding: const EdgeInsets.all(QavahSpacing.gutterMd),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => _stepPeriod(-1),
                            tooltip: 'Previous',
                            icon: Icon(
                              Icons.chevron_left,
                              color: colors.onSurface,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              _monthTitle(_selectedDate),
                              textAlign: TextAlign.center,
                              style: QavahTypography.titleMd.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: _jumpToday,
                            child: Text(
                              'Today',
                              style: QavahTypography.labelSm.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => _stepPeriod(1),
                            tooltip: 'Next',
                            icon: Icon(
                              Icons.chevron_right,
                              color: colors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: QavahSpacing.gutterXs),
                      Row(
                        children: [
                          for (final wd in weekdayHeaders)
                            Expanded(
                              child: Text(
                                wd,
                                textAlign: TextAlign.center,
                                style: QavahTypography.labelSm.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: QavahSpacing.gutterSm),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: gridDates.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 7,
                              mainAxisSpacing: 4,
                              crossAxisSpacing: 2,
                              childAspectRatio: 1.0,
                            ),
                        itemBuilder: (context, index) {
                          final day = gridDates[index];
                          final iso = PrayerScheduleEngine.formatDateIso(day);
                          final isSelected = iso == selectedIso;
                          final isToday = iso == todayIso;
                          final isCurrentMonth =
                              _calendarMode == 0 ||
                              day.month == _selectedDate.month;
                          final active = hasActivity(day);

                          return GestureDetector(
                            onTap: () => setState(() => _selectedDate = day),
                            behavior: HitTestBehavior.opaque,
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? colors.primary
                                    : (isToday
                                          ? colors.surfaceContainerHigh
                                          : Colors.transparent),
                                borderRadius: BorderRadius.circular(
                                  QavahRadii.md,
                                ),
                                border: isToday && !isSelected
                                    ? Border.all(color: colors.outline)
                                    : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${day.day}',
                                    style: QavahTypography.tabular(
                                      QavahTypography.labelSm.copyWith(
                                        color: isSelected
                                            ? colors.onPrimary
                                            : (isCurrentMonth
                                                  ? colors.onSurface
                                                  : colors.onSurfaceVariant
                                                        .withValues(
                                                          alpha: 0.45,
                                                        )),
                                        fontWeight: isSelected || isToday
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Container(
                                    width: 4,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: active
                                          ? (isSelected
                                                ? colors.onPrimary
                                                : colors.onSurface)
                                          : Colors.transparent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: QavahSpacing.gutterLg),

                // Selected Day Schedule
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Schedule · $selectedIso',
                        style: QavahTypography.tabular(
                          QavahTypography.headlineMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                    ),
                    QavahPillButton(
                      key: const Key('calendar_add_event_button'),
                      label: 'Add event',
                      icon: Icons.add,
                      compact: true,
                      variant: QavahPillButtonVariant.secondary,
                      onPressed: () => unawaited(_openEventSheet()),
                    ),
                  ],
                ),
                const SizedBox(height: QavahSpacing.gutterSm),

                if (dayPrayers.isEmpty &&
                    dayFasts.isEmpty &&
                    dayEvents.isEmpty &&
                    meditations.isEmpty)
                  QavahEmptyState(
                    icon: Icons.event_note_outlined,
                    title: 'Nothing scheduled for this day',
                    message: 'Your prayers, active fasting days, meditations, and personal events will appear here.',
                    actionLabel: 'Add calendar event',
                    onAction: () => unawaited(_openEventSheet()),
                  )
                else
                  QavahListGroup(
                    children: [
                      for (final f in dayFasts)
                        ListTile(
                          leading: Icon(
                            Icons.hourglass_bottom_outlined,
                            color: colors.onSurface,
                            size: 20,
                          ),
                          title: Text(
                            f.title,
                            style: QavahTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            'Active fast · ${f.fastingType}',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      for (final p in dayPrayers)
                        ListTile(
                          leading: Icon(
                            Icons.self_improvement_outlined,
                            color: colors.onSurface,
                            size: 20,
                          ),
                          title: Text(
                            p.title,
                            style: QavahTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            'Prayer · ${PrayerScheduleEngine.formatMinutesOfDay(p.timeOfDayMinutes)}',
                            style: QavahTypography.tabular(
                              QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      for (final ev in dayEvents)
                        ListTile(
                          onTap: () => unawaited(_openEventSheet(existing: ev)),
                          leading: Icon(
                            Icons.event_outlined,
                            color: colors.onSurface,
                            size: 20,
                          ),
                          title: Text(
                            ev.title,
                            style: QavahTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            ev.startMinutes == null
                                ? ev.category
                                : '${ev.category} · ${PrayerScheduleEngine.formatMinutesOfDay(ev.startMinutes!)}',
                            style: QavahTypography.tabular(
                              QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          trailing: Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      for (final m in meditations.take(3))
                        ListTile(
                          leading: Icon(
                            Icons.auto_stories_outlined,
                            color: colors.onSurface,
                            size: 20,
                          ),
                          title: Text(
                            m.scriptureRef,
                            style: QavahTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            m.scheduledMinutes == null
                                ? 'Meditation'
                                : 'Meditation · ${PrayerScheduleEngine.formatMinutesOfDay(m.scheduledMinutes!)}',
                            style: QavahTypography.tabular(
                              QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                const SizedBox(height: QavahSpacing.section),

                // Private Journal Section
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Private journal',
                            style: QavahTypography.headlineMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            cloudSync
                                ? 'Private · Local + Cloud Backup'
                                : 'Private · Local on device',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (biometricLockEnabled && journalUnlocked)
                      IconButton(
                        tooltip: 'Lock journal',
                        onPressed: () {
                          unawaited(
                            QavahHaptics.selection(
                              enabled: ref.read(hapticsEnabledProvider),
                            ),
                          );
                          ref.read(journalUnlockedProvider.notifier).lock();
                        },
                        icon: Icon(
                          Icons.lock_outline,
                          size: 20,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    if (!isJournalLocked)
                      QavahPillButton(
                        key: const Key('journal_new_entry_button'),
                        label: 'New entry',
                        icon: Icons.edit_outlined,
                        compact: true,
                        onPressed: () => unawaited(_openJournalSheet()),
                      ),
                  ],
                ),
                const SizedBox(height: QavahSpacing.gutterMd),

                if (isJournalLocked)
                  QavahEmptyState(
                    key: const Key('journal_biometric_locked_card'),
                    icon: Icons.fingerprint,
                    title: 'Private journal is locked',
                    message: 'Authenticate with your fingerprint, face, or device PIN to view and write private reflections.',
                    actionLabel: 'Unlock journal',
                    onAction: () async {
                      final ok = await ref
                          .read(biometricLockServiceProvider)
                          .authenticate(
                            reason: 'Unlock your Qavah Private Journal',
                          );
                      if (ok && mounted) {
                        unawaited(
                          QavahHaptics.confirm(
                            enabled: ref.read(hapticsEnabledProvider),
                          ),
                        );
                        ref.read(journalUnlockedProvider.notifier).unlock();
                      }
                    },
                  )
                else ...[
                  // Live Search Input
                  TextField(
                    key: const Key('journal_search_field'),
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: InputDecoration(
                      hintText: 'Search reflections or Scripture references…',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      suffixIcon: _searchQuery.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            ),
                    ),
                  ),
                  const SizedBox(height: QavahSpacing.gutterMd),

                  if (journalEntries.isEmpty)
                    QavahEmptyState(
                      icon: Icons.menu_book_outlined,
                      title: _searchQuery.isEmpty
                          ? 'Your private journal is empty'
                          : 'No matching reflections',
                      message: _searchQuery.isEmpty
                          ? 'Reflections stay private on your device by default. Link them to prayers, fasts, or Scripture whenever helpful.'
                          : 'Try another word or clear the search filter.',
                      actionLabel: _searchQuery.isEmpty
                          ? 'Write first entry'
                          : null,
                      onAction: _searchQuery.isEmpty
                          ? () => unawaited(_openJournalSheet())
                          : null,
                    )
                  else
                    Column(
                      children: [
                        for (var i = 0; i < journalEntries.length; i++) ...[
                          _JournalEntryCard(
                            entry: journalEntries[i],
                            linkedPrayerTitle:
                                journalEntries[i].linkedPrayerId != null
                                ? prayerById[journalEntries[i].linkedPrayerId!]
                                      ?.title
                                : null,
                            linkedFastTitle:
                                journalEntries[i].linkedFastingPlanId != null
                                ? fastById[journalEntries[i]
                                          .linkedFastingPlanId!]
                                      ?.title
                                : null,
                            onTap: () => unawaited(
                              _openJournalSheet(existing: journalEntries[i]),
                            ),
                            onExport: () {
                              final text = ref
                                  .read(journalRepositoryProvider)
                                  .formatEntryForExport(journalEntries[i]);
                              unawaited(
                                SharePlus.instance.share(
                                  ShareParams(
                                    text: text,
                                    subject: journalEntries[i].title,
                                  ),
                                ),
                              );
                            },
                          ),
                          if (i < journalEntries.length - 1)
                            const SizedBox(height: QavahSpacing.gutterSm),
                        ],
                      ],
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _JournalEntryCard extends StatelessWidget {
  const _JournalEntryCard({
    required this.entry,
    required this.linkedPrayerTitle,
    required this.linkedFastTitle,
    required this.onTap,
    required this.onExport,
  });

  final JournalEntry entry;
  final String? linkedPrayerTitle;
  final String? linkedFastTitle;
  final VoidCallback onTap;
  final VoidCallback onExport;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  entry.title,
                  style: QavahTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              IconButton(
                onPressed: onExport,
                tooltip: 'Export reflection',
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.ios_share_outlined,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          Text(
            entry.entryDateIso,
            style: QavahTypography.tabular(
              QavahTypography.labelSm.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
          if (entry.body.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterSm),
            Text(
              entry.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: QavahTypography.bodyMd.copyWith(color: colors.onSurface),
            ),
          ],
          if (linkedPrayerTitle != null ||
              linkedFastTitle != null ||
              (entry.linkedScriptureRef?.isNotEmpty ?? false)) ...[
            const SizedBox(height: QavahSpacing.gutterSm),
            Wrap(
              spacing: QavahSpacing.gutterXs,
              runSpacing: QavahSpacing.gutterXs,
              children: [
                if (entry.linkedScriptureRef?.isNotEmpty ?? false)
                  QavahChip(
                    label: entry.linkedScriptureRef!,
                    icon: Icons.menu_book_outlined,
                  ),
                if (linkedPrayerTitle != null)
                  QavahChip(
                    label: linkedPrayerTitle!,
                    icon: Icons.self_improvement_outlined,
                  ),
                if (linkedFastTitle != null)
                  QavahChip(
                    label: linkedFastTitle!,
                    icon: Icons.hourglass_bottom_outlined,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
