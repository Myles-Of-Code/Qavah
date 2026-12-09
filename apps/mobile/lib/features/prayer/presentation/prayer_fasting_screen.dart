import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/app/shell_placeholders.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';
import 'package:qavah_mobile/features/fasting/presentation/fasting_editor_sheet.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';
import 'package:qavah_mobile/features/prayer/presentation/prayer_editor_sheet.dart';

/// Production Prayer & Fasting screen faithfully implementing `prayer_fasting/code.html`.
class PrayerFastingScreen extends ConsumerStatefulWidget {
  const PrayerFastingScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  ConsumerState<PrayerFastingScreen> createState() =>
      _PrayerFastingScreenState();
}

class _PrayerFastingScreenState extends ConsumerState<PrayerFastingScreen> {
  late int _tabIndex;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    return QavahPageScroll(
      children: [
        QavahSegmentedTabs(
          labels: const ['Prayer', 'Fasting', 'Prayer Circle'],
          selectedIndex: _tabIndex,
          onSelected: (index) {
            if (index == 2) {
              context.push(QavahRoutes.prayerCircle);
              return;
            }
            setState(() => _tabIndex = index);
          },
        ),
        const SizedBox(height: QavahSpacing.gutterMd),
        Wrap(
          spacing: QavahSpacing.gutterSm,
          runSpacing: QavahSpacing.gutterSm,
          children: [
            QavahPillButton(
              key: const Key('pf_schedule_prayer_btn'),
              label: 'Schedule prayer',
              icon: Icons.alarm_add_outlined,
              compact: true,
              onPressed: () => showPrayerEditorSheet(context),
            ),
            QavahPillButton(
              key: const Key('pf_schedule_fast_btn'),
              label: 'Schedule fast',
              icon: Icons.hourglass_top_outlined,
              variant: QavahPillButtonVariant.secondary,
              compact: true,
              onPressed: () => showFastingEditorSheet(context),
            ),
          ],
        ),
        const SizedBox(height: QavahSpacing.gutterLg),
        if (_tabIndex == 0) const _PrayerTabBody() else const _FastingTabBody(),
      ],
    );
  }
}

class _PrayerTabBody extends ConsumerWidget {
  const _PrayerTabBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final prayersAsync = ref.watch(prayersStreamProvider);
    final exceptionsAsync = ref.watch(prayerExceptionsStreamProvider);
    final completionsAsync = ref.watch(prayerCompletionsStreamProvider);

    if (prayersAsync.isLoading) {
      return const QavahLoadingState(message: 'Loading your prayer watches...');
    }

    final prayers = prayersAsync.value ?? const <Prayer>[];
    final exceptions = exceptionsAsync.value ?? const <PrayerException>[];
    final completions = completionsAsync.value ?? const <PrayerCompletion>[];

    final today = DateTime.now();
    final todayIso = PrayerScheduleEngine.formatDateIso(today);
    final completedTodayIds = completions
        .where((c) => c.dateIso == todayIso)
        .map((c) => c.prayerId)
        .toSet();

    final todayOccurrences = PrayerScheduleEngine.occurrencesForDate(
      date: today,
      prayers: prayers.map(PrayerRepository.toSpec).toList(growable: false),
      exceptions: exceptions
          .map(PrayerRepository.toExceptionSpec)
          .toList(growable: false),
      completedPrayerIdsOnDate: completedTodayIds,
    );

    final prayersById = {for (final p in prayers) p.id: p};
    final completedCount = todayOccurrences.where((o) => o.isCompleted).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily watches',
                    style: QavahTypography.headlineLgMobile.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: QavahSpacing.gutterXs),
                  Text(
                    todayOccurrences.isEmpty
                        ? 'Quiet rhythm · Unified alerts'
                        : '$completedCount of ${todayOccurrences.length} completed today · Unified alerts',
                    style: QavahTypography.tabular(
                      QavahTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: QavahSpacing.gutterSm),
            QavahPillButton(
              key: const Key('add_prayer_button'),
              label: 'Add',
              icon: Icons.add,
              compact: true,
              onPressed: () => showPrayerEditorSheet(context),
            ),
          ],
        ),
        const SizedBox(height: QavahSpacing.gutterLg),
        if (prayers.isEmpty)
          QavahEmptyState(
            icon: Icons.self_improvement_outlined,
            title: 'No prayers scheduled yet',
            message: 'No prayers scheduled for today. Add a quiet rhythm when you’re ready.',
            actionLabel: 'Add prayer',
            onAction: () => showPrayerEditorSheet(context),
          )
        else if (todayOccurrences.isEmpty)
          const QavahEmptyState(
            icon: Icons.event_available_outlined,
            title: 'No watches scheduled for today',
            message: 'Your saved prayer series are scheduled for other days or skipped today.',
          )
        else
          QavahListGroup(
            children: [
              for (final occ in todayOccurrences)
                _PrayerRow(
                  occurrence: occ,
                  prayer: prayersById[occ.prayerId]!,
                  onToggleComplete: () {
                    final uid = ref.read(activeUserIdProvider);
                    ref
                        .read(prayerRepositoryProvider)
                        .toggleCompletion(
                          userId: uid,
                          prayerId: occ.prayerId,
                          dateIso: todayIso,
                        );
                  },
                  onOpenOptions: () => _showPrayerOptionsSheet(
                    context,
                    ref,
                    prayer: prayersById[occ.prayerId]!,
                    todayIso: todayIso,
                    totalCompletions: completions
                        .where((c) => c.prayerId == occ.prayerId)
                        .length,
                  ),
                ),
            ],
          ),
        if (prayers.isNotEmpty) ...[
          const SizedBox(height: QavahSpacing.gutterXl),
          Text(
            'All prayer series (${prayers.length})',
            style: QavahTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          QavahListGroup(
            children: [
              for (final p in prayers)
                ListTile(
                  title: Text(
                    p.title,
                    style: QavahTypography.titleMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    '${PrayerScheduleEngine.formatMinutesOfDay(p.timeOfDayMinutes)} · ${p.recurrenceRule}'
                    '${p.recurrenceEndDateIso != null ? ' · until ${p.recurrenceEndDateIso}' : ''}',
                    style: QavahTypography.tabular(
                      QavahTypography.labelSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  trailing: Icon(
                    Icons.more_horiz,
                    color: colors.onSurfaceVariant,
                  ),
                  onTap: () => _showPrayerOptionsSheet(
                    context,
                    ref,
                    prayer: p,
                    todayIso: todayIso,
                    totalCompletions: completions
                        .where((c) => c.prayerId == p.id)
                        .length,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }

  Future<void> _showPrayerOptionsSheet(
    BuildContext context,
    WidgetRef ref, {
    required Prayer prayer,
    required String todayIso,
    required int totalCompletions,
  }) async {
    final colors = QavahColors.of(context);
    final uid = ref.read(activeUserIdProvider);
    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(QavahSpacing.pageMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              prayer.title,
              style: QavahTypography.headlineMd.copyWith(
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterXs),
            Text(
              'Logged $totalCompletions time(s) · ${prayer.recurrenceRule}',
              style: QavahTypography.tabular(
                QavahTypography.bodyMd.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterLg),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit entire series'),
              onTap: () {
                Navigator.of(ctx).pop();
                showPrayerEditorSheet(context, existing: prayer);
              },
            ),
            ListTile(
              leading: const Icon(Icons.skip_next_outlined),
              title: const Text('Skip today only'),
              onTap: () async {
                Navigator.of(ctx).pop();
                await ref
                    .read(prayerRepositoryProvider)
                    .saveOccurrenceException(
                      userId: uid,
                      prayerId: prayer.id,
                      dateIso: todayIso,
                      isSkipped: true,
                    );
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Delete prayer series'),
              onTap: () async {
                Navigator.of(ctx).pop();
                await ref
                    .read(prayerRepositoryProvider)
                    .deletePrayer(userId: uid, prayerId: prayer.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerRow extends StatelessWidget {
  const _PrayerRow({
    required this.occurrence,
    required this.prayer,
    required this.onToggleComplete,
    required this.onOpenOptions,
  });

  final ScheduledPrayerOccurrence occurrence;
  final Prayer prayer;
  final VoidCallback onToggleComplete;
  final VoidCallback onOpenOptions;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final timeStr = PrayerScheduleEngine.formatMinutesOfDay(
      occurrence.timeOfDayMinutes,
    );

    return InkWell(
      onTap: onOpenOptions,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: QavahSpacing.gutterLg,
          vertical: QavahSpacing.gutterMd,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          occurrence.title,
                          style: QavahTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      if (occurrence.isCompleted) ...[
                        const SizedBox(width: QavahSpacing.gutterSm),
                        Text(
                          'Done',
                          style: QavahTypography.labelSm.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: QavahSpacing.gutterXs),
                  Text(
                    '$timeStr · ${prayer.recurrenceRule}'
                    '${prayer.reminderEnabled ? ' · ${prayer.reminderMinutesBefore}m before' : ''}',
                    style: QavahTypography.tabular(
                      QavahTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: QavahSpacing.gutterMd),
            QavahIconPillButton(
              key: Key('toggle_prayer_${occurrence.prayerId}'),
              icon: occurrence.isCompleted
                  ? Icons.check
                  : Icons.radio_button_unchecked,
              semanticLabel: occurrence.isCompleted
                  ? '${occurrence.title} completed'
                  : 'Mark ${occurrence.title} complete',
              active: occurrence.isCompleted,
              onPressed: onToggleComplete,
            ),
          ],
        ),
      ),
    );
  }
}

class _FastingTabBody extends ConsumerWidget {
  const _FastingTabBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final plansAsync = ref.watch(fastingPlansStreamProvider);

    if (plansAsync.isLoading) {
      return const QavahLoadingState(message: 'Loading fasting plans...');
    }

    final plans = plansAsync.value ?? const <FastingPlan>[];
    final today = DateTime.now();
    final activePlans = plans
        .where(
          (p) => FastingPlanEngine.isActiveOnDate(
            startDateIso: p.startDateIso,
            endDateIso: p.endDateIso,
            date: today,
          ),
        )
        .toList(growable: false);
    final otherPlans = plans
        .where((p) => !activePlans.contains(p))
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Fasting plans',
                style: QavahTypography.headlineLgMobile.copyWith(
                  color: colors.onSurface,
                ),
              ),
            ),
            const SizedBox(width: QavahSpacing.gutterSm),
            QavahPillButton(
              key: const Key('new_fast_button'),
              label: 'New',
              icon: Icons.add,
              compact: true,
              onPressed: () => showFastingEditorSheet(context),
            ),
          ],
        ),
        const SizedBox(height: QavahSpacing.gutterLg),
        if (plans.isEmpty)
          QavahEmptyState(
            icon: Icons.hourglass_empty,
            title: 'No fasting plans yet',
            message: 'Set aside a focused season of fasting with verified KJV Scripture themes and daily check-ins.',
            actionLabel: 'New fast',
            onAction: () => showFastingEditorSheet(context),
          )
        else ...[
          if (activePlans.length > 1) ...[
            Text(
              '${activePlans.length} overlapping active fasts',
              style: QavahTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterSm),
          ],
          for (final plan in activePlans) ...[
            _ActiveFastCard(plan: plan),
            const SizedBox(height: QavahSpacing.gutterMd),
          ],
          if (otherPlans.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterSm),
            Text(
              'Past & upcoming fasts',
              style: QavahTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterSm),
            QavahListGroup(
              children: [
                for (final plan in otherPlans)
                  ListTile(
                    title: Text(
                      plan.title,
                      style: QavahTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    subtitle: Text(
                      '${plan.fastingType} · ${plan.startDateIso} to ${plan.endDateIso}',
                      style: QavahTypography.tabular(
                        QavahTypography.labelSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showFastingDetailSheet(context, ref, plan),
                  ),
              ],
            ),
          ],
        ],
      ],
    );
  }
}

class _ActiveFastCard extends ConsumerWidget {
  const _ActiveFastCard({required this.plan});

  final FastingPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final today = DateTime.now();
    final todayIso = PrayerScheduleEngine.formatDateIso(today);
    final progress = FastingPlanEngine.computeProgress(
      startDateIso: plan.startDateIso,
      endDateIso: plan.endDateIso,
      today: today,
    );
    final theme = FastingPlanEngine.themeByKey(plan.themeKey);
    final daysAsync = ref.watch(fastingDaysStreamProvider(plan.id));
    final days = daysAsync.value ?? const <FastingDay>[];
    FastingDay? todayRow;
    for (final d in days) {
      if (d.dateIso == todayIso) {
        todayRow = d;
        break;
      }
    }

    return QavahCard(
      variant: QavahCardVariant.action,
      onTap: () => _showFastingDetailSheet(context, ref, plan),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Active plan · ${theme?.name ?? plan.fastingType}',
                      style: QavahTypography.labelSm.copyWith(
                        color: colors.tertiary,
                      ),
                    ),
                    const SizedBox(height: QavahSpacing.gutterXs),
                    Text(
                      plan.title,
                      style: QavahTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Day ${progress.currentDay} / ${progress.totalDays}',
                style: QavahTypography.tabular(
                  QavahTypography.labelLg.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          ClipRRect(
            borderRadius: BorderRadius.circular(QavahRadii.full),
            child: LinearProgressIndicator(
              value: progress.progress,
              minHeight: 8,
              backgroundColor: colors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(colors.tertiary),
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Text(
            todayRow != null
                ? 'Today’s focus: ${todayRow.prayerPoints} (${todayRow.scriptureRef})'
                : '${plan.fastingType} · ${plan.startDateIso} to ${plan.endDateIso}',
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (todayRow != null) ...[
            const SizedBox(height: QavahSpacing.gutterMd),
            QavahPillButton(
              label: todayRow.completed
                  ? 'Day ${todayRow.dayNumber} completed'
                  : 'Mark day ${todayRow.dayNumber} complete',
              variant: todayRow.completed
                  ? QavahPillButtonVariant.secondary
                  : QavahPillButtonVariant.primary,
              onPressed: () {
                final uid = ref.read(activeUserIdProvider);
                ref
                    .read(fastingRepositoryProvider)
                    .updateDayCheckIn(
                      userId: uid,
                      dayId: todayRow!.id,
                      completed: !todayRow.completed,
                    );
              },
            ),
          ],
        ],
      ),
    );
  }
}

Future<void> _showFastingDetailSheet(
  BuildContext context,
  WidgetRef ref,
  FastingPlan plan,
) async {
  await showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      maxChildSize: 0.94,
      builder: (context, scrollController) =>
          _FastingDetailBody(plan: plan, scrollController: scrollController),
    ),
  );
}

class _FastingDetailBody extends ConsumerWidget {
  const _FastingDetailBody({
    required this.plan,
    required this.scrollController,
  });

  final FastingPlan plan;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final daysAsync = ref.watch(fastingDaysStreamProvider(plan.id));
    final days = daysAsync.value ?? const <FastingDay>[];
    final uid = ref.read(activeUserIdProvider);

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.all(QavahSpacing.pageMargin),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plan.title,
                    style: QavahTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: QavahSpacing.gutterXs),
                  Text(
                    '${plan.fastingType} · ${plan.startDateIso} to ${plan.endDateIso}',
                    style: QavahTypography.tabular(
                      QavahTypography.labelSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            QavahIconPillButton(
              icon: Icons.edit_outlined,
              semanticLabel: 'Edit fasting plan',
              onPressed: () {
                Navigator.of(context).pop();
                showFastingEditorSheet(context, existing: plan);
              },
            ),
            const SizedBox(width: QavahSpacing.gutterXs),
            QavahIconPillButton(
              icon: Icons.delete_outline,
              semanticLabel: 'Delete fasting plan',
              onPressed: () async {
                Navigator.of(context).pop();
                await ref
                    .read(fastingRepositoryProvider)
                    .deletePlan(userId: uid, planId: plan.id);
              },
            ),
          ],
        ),
        const SizedBox(height: QavahSpacing.gutterLg),
        for (final day in days) ...[
          QavahCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Day ${day.dayNumber} · ${day.dateIso}',
                        style: QavahTypography.tabular(
                          QavahTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                    ),
                    QavahIconPillButton(
                      icon: day.completed
                          ? Icons.check
                          : Icons.radio_button_unchecked,
                      semanticLabel: 'Toggle Day ${day.dayNumber}',
                      active: day.completed,
                      onPressed: () => ref
                          .read(fastingRepositoryProvider)
                          .updateDayCheckIn(
                            userId: uid,
                            dayId: day.id,
                            completed: !day.completed,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: QavahSpacing.gutterXs),
                Text(
                  '${day.scriptureRef} — ${day.prayerPoints}',
                  style: QavahTypography.bodyMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (day.personalNote.isNotEmpty) ...[
                  const SizedBox(height: QavahSpacing.gutterSm),
                  Text(
                    'Note: ${day.personalNote}',
                    style: QavahTypography.labelSm.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
        ],
      ],
    );
  }
}
