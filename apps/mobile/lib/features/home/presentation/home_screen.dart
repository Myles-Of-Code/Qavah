import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/native/qavah_haptics.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/fasting/presentation/fasting_editor_sheet.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';
import 'package:qavah_mobile/features/prayer/presentation/prayer_editor_sheet.dart';
import 'package:qavah_mobile/features/profile/presentation/onboarding_card.dart';

/// Home Dashboard matching `home/code.html` in the Qavah Monochrome Editorial
/// design system, backed 100% by local Drift SQLite and verified KJV SQLite.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Timer? _clockTimer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  String _greeting(int hour) {
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _watchLabel(int hour) {
    if (hour >= 5 && hour < 12) return 'Morning watch';
    if (hour >= 12 && hour < 17) return 'Midday watch';
    if (hour >= 17 && hour < 22) return 'Evening watch';
    return 'Night watch';
  }

  String _formatDate(DateTime dt) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${weekdays[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}';
  }

  String _firstName(String? fullName) {
    if (fullName == null) return '';
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return '';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  Future<void> _openGuidedPrayerSheet(
    Prayer prayer,
    String todayIso,
    bool isCompleted,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _GuidedPrayerSessionSheet(
        prayer: prayer,
        todayIso: todayIso,
        initiallyCompleted: isCompleted,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final authUser = ref.watch(authUserProvider).value;
    final profileAsync = ref.watch(userProfileRowProvider);
    final bibleRepoAsync = ref.watch(bibleRepositoryProvider);
    final prayers = ref.watch(prayersStreamProvider).value ?? const <Prayer>[];
    final exceptions =
        ref.watch(prayerExceptionsStreamProvider).value ??
        const <PrayerException>[];
    final completions =
        ref.watch(prayerCompletionsStreamProvider).value ??
        const <PrayerCompletion>[];
    final fastingPlans =
        ref.watch(fastingPlansStreamProvider).value ?? const <FastingPlan>[];
    final meditations =
        ref.watch(meditationsStreamProvider).value ?? const <Meditation>[];

    final todayIso = PrayerScheduleEngine.formatDateIso(_now);
    final completedTodayIds = completions
        .where((c) => c.dateIso == todayIso)
        .map((c) => c.prayerId)
        .toSet();

    final prayerSpecs = prayers.map(PrayerRepository.toSpec).toList();
    final exceptionSpecs = exceptions
        .map(PrayerRepository.toExceptionSpec)
        .toList();

    final nextPrayer = PrayerScheduleEngine.findNextPrayer(
      prayers: prayerSpecs,
      exceptions: exceptionSpecs,
      completedKeys: completions
          .map((c) => '${c.prayerId}::${c.dateIso}')
          .toSet(),
      now: _now,
    );

    final todayOccurrences = PrayerScheduleEngine.occurrencesForDate(
      date: _now,
      prayers: prayerSpecs,
      exceptions: exceptionSpecs,
      completedPrayerIdsOnDate: completedTodayIds,
    );
    final prayerById = {for (final p in prayers) p.id: p};

    final activeFasts = fastingPlans.where((plan) {
      return todayIso.compareTo(plan.startDateIso) >= 0 &&
          todayIso.compareTo(plan.endDateIso) <= 0;
    }).toList();

    final displayName = _firstName(
      profileAsync.value?.displayName.isNotEmpty == true
          ? profileAsync.value!.displayName
          : authUser?.displayName,
    );
    final greetingText = displayName.isEmpty
        ? _greeting(_now.hour)
        : '${_greeting(_now.hour)}, $displayName';

    final showOnboarding =
        !profileAsync.isLoading && profileAsync.value == null;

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
                // Greeting & Watch Period
                Text(
                  greetingText,
                  style: QavahTypography.displayLgMobile.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: QavahSpacing.gutterXs),
                Wrap(
                  spacing: QavahSpacing.gutterSm,
                  runSpacing: QavahSpacing.gutterXs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      _formatDate(_now),
                      style: QavahTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    QavahChip(
                      label: _watchLabel(_now.hour),
                      icon: Icons.schedule,
                    ),
                  ],
                ),

                if (showOnboarding) ...[
                  const SizedBox(height: QavahSpacing.gutterLg),
                  const OnboardingProfileCard(),
                ],

                const SizedBox(height: QavahSpacing.gutterXl),

                // Offline Monochrome Scripture of the Day Hero Card
                bibleRepoAsync.when(
                  loading: () => const QavahCard(
                    child: QavahLoadingState(
                      message: 'Loading Scripture of the Day…',
                    ),
                  ),
                  error: (err, _) => QavahErrorState(
                    title: 'Scripture unavailable',
                    message: 'Could not open local KJV database.',
                    onRetry: () => ref.invalidate(bibleRepositoryProvider),
                  ),
                  data: (repo) {
                    final passage = repo.getScriptureOfTheDay(_now);
                    return _ScriptureHeroCard(
                      passage: passage,
                      onReadChapter: () {
                        ref
                            .read(bibleReaderLocationProvider.notifier)
                            .open(
                              bookId: passage.bookId,
                              chapter: passage.chapter,
                              verse: passage.verseStart,
                            );
                        context.go(QavahRoutes.bible);
                      },
                    );
                  },
                ),

                const SizedBox(height: QavahSpacing.gutterLg),

                // Prominent Quick Schedule Actions (Prayer & Fasting)
                Wrap(
                  spacing: QavahSpacing.gutterSm,
                  runSpacing: QavahSpacing.gutterSm,
                  children: [
                    QavahPillButton(
                      key: const Key('home_schedule_prayer_btn'),
                      label: 'Schedule prayer',
                      icon: Icons.alarm_add_outlined,
                      compact: true,
                      onPressed: () =>
                          unawaited(showPrayerEditorSheet(context)),
                    ),
                    QavahPillButton(
                      key: const Key('home_schedule_fast_btn'),
                      label: 'Schedule fast',
                      icon: Icons.hourglass_top_outlined,
                      variant: QavahPillButtonVariant.secondary,
                      compact: true,
                      onPressed: () =>
                          unawaited(showFastingEditorSheet(context)),
                    ),
                  ],
                ),

                const SizedBox(height: QavahSpacing.gutterLg),

                // Next Prayer Action Card
                _NextPrayerCard(
                  nextPrayer: nextPrayer,
                  prayers: prayers,
                  now: _now,
                  todayIso: todayIso,
                  onCreateFirst: () =>
                      unawaited(showPrayerEditorSheet(context)),
                  onStartPrayer: (prayer, isCompleted) => unawaited(
                    _openGuidedPrayerSheet(prayer, todayIso, isCompleted),
                  ),
                  onToggleComplete: (prayerId, dateIso) async {
                    final uid = ref.read(activeUserIdProvider);
                    unawaited(
                      QavahHaptics.confirm(
                        enabled: ref.read(hapticsEnabledProvider),
                      ),
                    );
                    await ref
                        .read(prayerRepositoryProvider)
                        .toggleCompletion(
                          userId: uid,
                          prayerId: prayerId,
                          dateIso: dateIso,
                        );
                  },
                ),

                // Active Fasting Plan Card(s) — surfaces ALL active overlapping fasts
                if (activeFasts.isNotEmpty) ...[
                  const SizedBox(height: QavahSpacing.gutterLg),
                  for (var i = 0; i < activeFasts.length; i++) ...[
                    _ActiveFastCard(
                      plan: activeFasts[i],
                      todayIso: todayIso,
                      onTap: () => context.go(QavahRoutes.prayer),
                    ),
                    if (i < activeFasts.length - 1)
                      const SizedBox(height: QavahSpacing.gutterSm),
                  ],
                ],

                const SizedBox(height: QavahSpacing.gutterLg),

                // Mood & Word Entry Card (monochrome)
                QavahCard(
                  key: const Key('home_mood_word_card'),
                  variant: QavahCardVariant.action,
                  onTap: () => context.push(QavahRoutes.mood),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHigh,
                          shape: BoxShape.circle,
                          border: Border.all(color: colors.outlineVariant),
                        ),
                        child: Icon(
                          Icons.favorite_border,
                          size: 20,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(width: QavahSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mood & Word',
                              style: QavahTypography.titleMd.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'How is your spirit today? Check in for verified Scripture.',
                              style: QavahTypography.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
                    ],
                  ),
                ),

                const SizedBox(height: QavahSpacing.gutterXl),

                // Today's Rhythm
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Today's rhythm",
                        style: QavahTypography.headlineMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go(QavahRoutes.journal),
                      child: Text(
                        'Calendar',
                        style: QavahTypography.labelSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: QavahSpacing.gutterSm),

                if (todayOccurrences.isEmpty && meditations.isEmpty)
                  QavahEmptyState(
                    icon: Icons.self_improvement_outlined,
                    title: 'Your day is open',
                    message: 'Add a daily prayer rhythm or save a Scripture meditation to shape your quiet moments.',
                    actionLabel: 'Plan prayer rhythm',
                    onAction: () => context.go(QavahRoutes.prayer),
                  )
                else
                  QavahListGroup(
                    children: [
                      for (final occ in todayOccurrences)
                        if (prayerById[occ.prayerId] != null)
                          _TodayRhythmPrayerRow(
                            prayer: prayerById[occ.prayerId]!,
                            title: occ.title,
                            timeMinutes: occ.timeOfDayMinutes,
                            completed: occ.isCompleted,
                            onToggle: () async {
                              final uid = ref.read(activeUserIdProvider);
                              await ref
                                  .read(prayerRepositoryProvider)
                                  .toggleCompletion(
                                    userId: uid,
                                    prayerId: occ.prayerId,
                                    dateIso: todayIso,
                                  );
                            },
                            onTap: () => unawaited(
                              _openGuidedPrayerSheet(
                                prayerById[occ.prayerId]!,
                                todayIso,
                                occ.isCompleted,
                              ),
                            ),
                          ),
                      for (final med in meditations.take(5))
                        ListTile(
                          leading: Icon(
                            Icons.auto_stories_outlined,
                            color: colors.onSurface,
                            size: 20,
                          ),
                          title: Text(
                            med.scriptureRef,
                            style: QavahTypography.titleMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            med.scheduledMinutes == null
                                ? 'Meditation'
                                : 'Meditation · ${PrayerScheduleEngine.formatMinutesOfDay(med.scheduledMinutes!)}',
                            style: QavahTypography.tabular(
                              QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right,
                            color: colors.onSurfaceVariant,
                          ),
                          onTap: () {
                            ref
                                .read(bibleReaderLocationProvider.notifier)
                                .open(
                                  bookId: med.bookId,
                                  chapter: med.chapter,
                                  verse: med.verseStart,
                                );
                            context.go(QavahRoutes.bible);
                          },
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ScriptureHeroCard extends StatelessWidget {
  const _ScriptureHeroCard({
    required this.passage,
    required this.onReadChapter,
  });

  final DailyScripturePassage passage;
  final VoidCallback onReadChapter;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      key: const Key('home_scripture_hero_card'),
      variant: QavahCardVariant.inverted,
      padding: const EdgeInsets.all(QavahSpacing.gutterXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: QavahSpacing.gutterSm,
            runSpacing: QavahSpacing.gutterXs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'SCRIPTURE OF THE DAY',
                style: QavahTypography.labelSm.copyWith(
                  color: colors.onPrimary.withValues(alpha: 0.72),
                  letterSpacing: 1.0,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.onPrimary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(QavahRadii.full),
                ),
                child: Text(
                  passage.theme,
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Text(
            '“${passage.text}”',
            style: QavahTypography.scriptureLg.copyWith(
              color: colors.onPrimary,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${passage.reference} · ${passage.translation}',
                  style: QavahTypography.labelLg.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ),
              const SizedBox(width: QavahSpacing.gutterSm),
              Material(
                color: colors.onPrimary,
                shape: const StadiumBorder(),
                child: InkWell(
                  onTap: onReadChapter,
                  customBorder: const StadiumBorder(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: QavahSpacing.gutterMd,
                      vertical: QavahSpacing.gutterSm,
                    ),
                    child: Text(
                      'Read chapter',
                      style: QavahTypography.labelSm.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NextPrayerCard extends StatelessWidget {
  const _NextPrayerCard({
    required this.nextPrayer,
    required this.prayers,
    required this.now,
    required this.todayIso,
    required this.onCreateFirst,
    required this.onStartPrayer,
    required this.onToggleComplete,
  });

  final ScheduledPrayerOccurrence? nextPrayer;
  final List<Prayer> prayers;
  final DateTime now;
  final String todayIso;
  final VoidCallback onCreateFirst;
  final void Function(Prayer prayer, bool isCompleted) onStartPrayer;
  final Future<void> Function(String prayerId, String dateIso) onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);

    if (nextPrayer == null) {
      return QavahCard(
        key: const Key('home_next_prayer_empty_card'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'NEXT PRAYER',
              style: QavahTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterSm),
            Text(
              prayers.isEmpty
                  ? 'No prayer times scheduled yet'
                  : 'All upcoming prayers completed',
              style: QavahTypography.titleMd.copyWith(color: colors.onSurface),
            ),
            const SizedBox(height: QavahSpacing.gutterXs),
            Text(
              prayers.isEmpty
                  ? 'Set a calm daily or weekly prayer rhythm with optional reminders.'
                  : 'Rest in stillness, or add another prayer session whenever ready.',
              style: QavahTypography.bodyMd.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterMd),
            QavahPillButton(
              label: prayers.isEmpty ? 'Create first prayer' : 'Manage prayers',
              icon: Icons.add,
              compact: true,
              onPressed: onCreateFirst,
            ),
          ],
        ),
      );
    }

    final match = prayers
        .where((p) => p.id == nextPrayer!.prayerId)
        .firstOrNull;
    final countdown = _formatCountdown(nextPrayer!.scheduledAt.difference(now));
    final timeStr = PrayerScheduleEngine.formatMinutesOfDay(
      nextPrayer!.timeOfDayMinutes,
    );

    return QavahCard(
      key: const Key('home_next_prayer_card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'NEXT PRAYER',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              Text(
                countdown,
                style: QavahTypography.tabular(
                  QavahTypography.labelSm.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          Text(
            nextPrayer!.title,
            style: QavahTypography.headlineMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: 2),
          Text(
            '$timeStr · ${nextPrayer!.dateIso == todayIso ? 'Today' : nextPrayer!.dateIso}',
            style: QavahTypography.tabular(
              QavahTypography.bodyMd.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Wrap(
            spacing: QavahSpacing.gutterSm,
            runSpacing: QavahSpacing.gutterSm,
            children: [
              if (match != null)
                QavahPillButton(
                  label: 'Start prayer',
                  icon: Icons.play_arrow_rounded,
                  compact: true,
                  onPressed: () => onStartPrayer(match, false),
                ),
              QavahPillButton(
                label: 'Mark complete',
                icon: Icons.check,
                variant: QavahPillButtonVariant.secondary,
                compact: true,
                onPressed: () => unawaited(
                  onToggleComplete(nextPrayer!.prayerId, nextPrayer!.dateIso),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _formatCountdown(Duration delta) {
    if (delta.isNegative || delta.inMinutes == 0) {
      return 'Now';
    }
    if (delta.inDays >= 1) {
      return 'in ${delta.inDays}d ${delta.inHours % 24}h';
    }
    if (delta.inHours >= 1) {
      return 'in ${delta.inHours}h ${delta.inMinutes % 60}m';
    }
    return 'in ${delta.inMinutes}m';
  }
}

class _ActiveFastCard extends StatelessWidget {
  const _ActiveFastCard({
    required this.plan,
    required this.todayIso,
    required this.onTap,
  });

  final FastingPlan plan;
  final String todayIso;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final start =
        PrayerScheduleEngine.parseDateIso(plan.startDateIso) ?? DateTime.now();
    final end = PrayerScheduleEngine.parseDateIso(plan.endDateIso) ?? start;
    final today = PrayerScheduleEngine.parseDateIso(todayIso) ?? DateTime.now();
    final totalDays = (end.difference(start).inDays + 1).clamp(1, 3650);
    final currentDay = (today.difference(start).inDays + 1).clamp(1, totalDays);
    final progress = totalDays > 0 ? currentDay / totalDays : 0.0;

    return QavahCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'ACTIVE FAST',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              Text(
                'Day $currentDay of $totalDays',
                style: QavahTypography.tabular(
                  QavahTypography.labelSm.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Text(
            plan.title,
            style: QavahTypography.titleMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: 2),
          Text(
            '${plan.fastingType} · ${plan.startDateIso} to ${plan.endDateIso}',
            style: QavahTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          ClipRRect(
            borderRadius: BorderRadius.circular(QavahRadii.full),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: colors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayRhythmPrayerRow extends StatelessWidget {
  const _TodayRhythmPrayerRow({
    required this.prayer,
    required this.title,
    required this.timeMinutes,
    required this.completed,
    required this.onToggle,
    required this.onTap,
  });

  final Prayer prayer;
  final String title;
  final int timeMinutes;
  final bool completed;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return ListTile(
      onTap: onTap,
      leading: IconButton(
        onPressed: onToggle,
        tooltip: completed ? 'Mark incomplete' : 'Mark complete',
        icon: Icon(
          completed ? Icons.check_circle : Icons.radio_button_unchecked,
          color: completed ? colors.primary : colors.onSurfaceVariant,
        ),
      ),
      title: Text(
        title,
        style: QavahTypography.titleMd.copyWith(
          color: completed ? colors.onSurfaceVariant : colors.onSurface,
          decoration: completed ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        PrayerScheduleEngine.formatMinutesOfDay(timeMinutes),
        style: QavahTypography.tabular(
          QavahTypography.labelSm.copyWith(color: colors.onSurfaceVariant),
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
    );
  }
}

class _GuidedPrayerSessionSheet extends ConsumerStatefulWidget {
  const _GuidedPrayerSessionSheet({
    required this.prayer,
    required this.todayIso,
    required this.initiallyCompleted,
  });

  final Prayer prayer;
  final String todayIso;
  final bool initiallyCompleted;

  @override
  ConsumerState<_GuidedPrayerSessionSheet> createState() =>
      _GuidedPrayerSessionSheetState();
}

class _GuidedPrayerSessionSheetState
    extends ConsumerState<_GuidedPrayerSessionSheet> {
  Timer? _timer;
  int _elapsedSeconds = 0;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_running && mounted) {
        setState(() => _elapsedSeconds++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatElapsed(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return Padding(
      padding: const EdgeInsets.all(QavahSpacing.gutterXl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'IN PRAYER',
            textAlign: TextAlign.center,
            style: QavahTypography.labelSm.copyWith(
              color: colors.onSurfaceVariant,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          Text(
            widget.prayer.title,
            textAlign: TextAlign.center,
            style: QavahTypography.headlineLgMobile.copyWith(
              color: colors.onSurface,
            ),
          ),
          if (widget.prayer.description.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterSm),
            Text(
              widget.prayer.description,
              textAlign: TextAlign.center,
              style: QavahTypography.bodyMd.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: QavahSpacing.gutterXl),
          Text(
            _formatElapsed(_elapsedSeconds),
            textAlign: TextAlign.center,
            style: QavahTypography.tabular(
              QavahTypography.displayLgMobile.copyWith(
                fontSize: 44,
                color: colors.onSurface,
              ),
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterXl),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: QavahSpacing.gutterSm,
            runSpacing: QavahSpacing.gutterSm,
            children: [
              QavahPillButton(
                label: _running ? 'Pause' : 'Resume',
                icon: _running ? Icons.pause : Icons.play_arrow,
                variant: QavahPillButtonVariant.secondary,
                onPressed: () => setState(() => _running = !_running),
              ),
              QavahPillButton(
                label: widget.initiallyCompleted ? 'Done' : 'Complete prayer',
                icon: Icons.check,
                onPressed: () async {
                  if (!widget.initiallyCompleted) {
                    final uid = ref.read(activeUserIdProvider);
                    await ref
                        .read(prayerRepositoryProvider)
                        .toggleCompletion(
                          userId: uid,
                          prayerId: widget.prayer.id,
                          dateIso: widget.todayIso,
                        );
                  }
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
        ],
      ),
    );
  }
}
