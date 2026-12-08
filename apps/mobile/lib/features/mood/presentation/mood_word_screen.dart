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
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/mood/data/mood_repository.dart';

/// Mood & Word screen faithfully implementing `mood_word/code.html` with a
/// restrained tactile 1–10 intensity dial, verbatim offline KJV Scripture,
/// Strong's anchor badge, opt-in Layer-2 pastoral reflection, and Mood History.
class MoodWordScreen extends ConsumerStatefulWidget {
  const MoodWordScreen({super.key});

  @override
  ConsumerState<MoodWordScreen> createState() => _MoodWordScreenState();
}

class _MoodWordScreenState extends ConsumerState<MoodWordScreen> {
  String _selectedMood = 'anxious';
  int _intensity = 5;
  final _noteController = TextEditingController();
  ResolvedMoodWord? _resolved;
  bool _resolving = false;
  bool _saving = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  IconData _moodIcon(String key) {
    return switch (key) {
      'anxious' => Icons.air,
      'weary' => Icons.bedtime_outlined,
      'grateful' => Icons.wb_sunny_outlined,
      'peaceful' => Icons.water_outlined,
      'seeking' => Icons.explore_outlined,
      'grieving' => Icons.healing_outlined,
      'hopeful' => Icons.wb_twilight_outlined,
      'conflicted' => Icons.balance_outlined,
      _ => Icons.favorite_border,
    };
  }

  Future<void> _refreshWord(BibleRepository bibleRepo) async {
    setState(() => _resolving = true);
    try {
      final aiOptIn =
          ref.read(userSettingsProvider).value?.aiMoodConsentOptIn ?? false;
      final res = await ref
          .read(moodRepositoryProvider)
          .resolveWord(
            bibleRepo: bibleRepo,
            moodKey: _selectedMood,
            intensity: _intensity,
            aiConsentOptIn: aiOptIn,
          );
      if (mounted) {
        setState(() => _resolved = res);
      }
    } finally {
      if (mounted) setState(() => _resolving = false);
    }
  }

  Future<void> _logCheckIn(ResolvedMoodWord resolved) async {
    setState(() => _saving = true);
    try {
      final uid = ref.read(activeUserIdProvider);
      await ref
          .read(moodRepositoryProvider)
          .saveCheckIn(
            userId: uid,
            resolved: resolved,
            personalNote: _noteController.text,
          );
      unawaited(
        QavahHaptics.confirm(enabled: ref.read(hapticsEnabledProvider)),
      );
      _noteController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Logged ${resolved.mood.label} (${resolved.intensity}/10) with ${resolved.recommendation.reference}.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bibleAsync = ref.watch(bibleRepositoryProvider);
    final history =
        ref.watch(moodHistoryStreamProvider).value ?? const <MoodEntry>[];
    final themeMode = ref.watch(themeModeProvider);
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: 'Mood & Word',
              onBack: () => context.pop(),
              trailing: [
                QavahIconPillButton(
                  icon: isDark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  semanticLabel: 'Toggle theme',
                  onPressed: () =>
                      ref.read(themeModeProvider.notifier).toggleLightDark(),
                ),
              ],
            ),
            Expanded(
              child: bibleAsync.when(
                loading: () =>
                    const QavahLoadingState(message: 'Loading verified KJV…'),
                error: (err, _) => QavahErrorState(
                  title: 'Scripture unavailable',
                  message: '$err',
                  onRetry: () => ref.invalidate(bibleRepositoryProvider),
                ),
                data: (bibleRepo) {
                  final active =
                      _resolved ??
                      _buildSyncLayer1(bibleRepo, _selectedMood, _intensity);

                  return ListView(
                    padding: const EdgeInsets.fromLTRB(
                      QavahSpacing.pageMargin,
                      QavahSpacing.gutterSm,
                      QavahSpacing.pageMargin,
                      QavahSpacing.gutterXl,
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
                                'Mood reader',
                                style: QavahTypography.labelSm.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: QavahSpacing.gutterXs),
                              Text(
                                'How is your heart today?',
                                style: QavahTypography.headlineLgMobile
                                    .copyWith(color: colors.onSurface),
                              ),
                              const SizedBox(height: QavahSpacing.gutterMd),

                              // 8-Mood Monochrome Grid
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: MoodWordCatalog.moods.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 4,
                                      mainAxisSpacing: QavahSpacing.gutterSm,
                                      crossAxisSpacing: QavahSpacing.gutterSm,
                                      childAspectRatio: 0.92,
                                    ),
                                itemBuilder: (context, index) {
                                  final mood = MoodWordCatalog.moods[index];
                                  final selected = mood.key == _selectedMood;
                                  return Material(
                                    color: selected
                                        ? colors.primary
                                        : colors.surfaceContainerLow,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        QavahRadii.lg,
                                      ),
                                      side: selected
                                          ? BorderSide.none
                                          : BorderSide(
                                              color: colors.outlineVariant,
                                            ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: InkWell(
                                      key: Key('mood_tile_${mood.key}'),
                                      onTap: () {
                                        setState(() {
                                          _selectedMood = mood.key;
                                          _resolved = _buildSyncLayer1(
                                            bibleRepo,
                                            mood.key,
                                            _intensity,
                                          );
                                        });
                                        unawaited(
                                          QavahHaptics.selection(
                                            enabled: ref.read(
                                              hapticsEnabledProvider,
                                            ),
                                          ),
                                        );
                                        unawaited(_refreshWord(bibleRepo));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(6),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              _moodIcon(mood.key),
                                              size: 20,
                                              color: selected
                                                  ? colors.onPrimary
                                                  : colors.onSurface,
                                            ),
                                            const SizedBox(height: 4),
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                mood.label,
                                                maxLines: 1,
                                                style: QavahTypography.labelSm
                                                    .copyWith(
                                                      color: selected
                                                          ? colors.onPrimary
                                                          : colors.onSurface,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(height: QavahSpacing.gutterLg),

                              // Restrained Tactile 1–10 Intensity Dial
                              QavahCard(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'INTENSITY',
                                            style: QavahTypography.labelSm
                                                .copyWith(
                                                  color:
                                                      colors.onSurfaceVariant,
                                                  letterSpacing: 0.8,
                                                ),
                                          ),
                                        ),
                                        Text(
                                          '$_intensity / 10 · ${MoodWordCatalog.intensityBandLabel(_intensity)}',
                                          key: const Key(
                                            'mood_intensity_readout',
                                          ),
                                          style: QavahTypography.tabular(
                                            QavahTypography.labelSm.copyWith(
                                              color: colors.onSurface,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: QavahSpacing.gutterSm,
                                    ),
                                    Row(
                                      children: [
                                        for (var n = 1; n <= 10; n++)
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 1.5,
                                                  ),
                                              child: GestureDetector(
                                                key: Key('intensity_dial_$n'),
                                                onTap: () {
                                                  setState(() {
                                                    _intensity = n;
                                                    _resolved =
                                                        _buildSyncLayer1(
                                                          bibleRepo,
                                                          _selectedMood,
                                                          n,
                                                        );
                                                  });
                                                  unawaited(
                                                    QavahHaptics.selection(
                                                      enabled: ref.read(
                                                        hapticsEnabledProvider,
                                                      ),
                                                    ),
                                                  );
                                                  unawaited(
                                                    _refreshWord(bibleRepo),
                                                  );
                                                },
                                                child: AnimatedContainer(
                                                  duration:
                                                      QavahMotion.stateChange,
                                                  height: 36,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: n == _intensity
                                                        ? colors.primary
                                                        : (n < _intensity
                                                              ? colors
                                                                    .surfaceContainerHigh
                                                              : colors
                                                                    .surfaceContainer),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          QavahRadii.sm,
                                                        ),
                                                  ),
                                                  child: Text(
                                                    '$n',
                                                    style: QavahTypography.tabular(
                                                      QavahTypography.labelSm
                                                          .copyWith(
                                                            color:
                                                                n == _intensity
                                                                ? colors
                                                                      .onPrimary
                                                                : colors
                                                                      .onSurface,
                                                            fontWeight:
                                                                n == _intensity
                                                                ? FontWeight
                                                                      .w700
                                                                : FontWeight
                                                                      .w500,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: QavahSpacing.gutterLg),

                              // Verified KJV Word Recommendation Card
                              QavahCard(
                                key: const Key('mood_recommendation_card'),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            active.mood.tagTitle,
                                            style: QavahTypography.labelSm
                                                .copyWith(
                                                  color:
                                                      colors.onSurfaceVariant,
                                                ),
                                          ),
                                        ),
                                        Text(
                                          active.usedAiEncouragement
                                              ? 'KJV · AI Note'
                                              : 'KJV',
                                          style: QavahTypography.labelSm
                                              .copyWith(
                                                color: colors.onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: QavahSpacing.gutterMd,
                                    ),
                                    Text(
                                      '“${active.verifiedVerseText}”',
                                      style: QavahTypography.scriptureLg
                                          .copyWith(color: colors.onSurface),
                                    ),
                                    const SizedBox(
                                      height: QavahSpacing.gutterMd,
                                    ),
                                    Wrap(
                                      spacing: QavahSpacing.gutterSm,
                                      runSpacing: QavahSpacing.gutterXs,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          active.recommendation.reference,
                                          style: QavahTypography.headlineMd
                                              .copyWith(
                                                color: colors.onSurface,
                                              ),
                                        ),
                                        QavahChip(
                                          label: active
                                              .recommendation
                                              .strongsLabel,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: QavahSpacing.gutterSm,
                                    ),
                                    Text(
                                      _resolving
                                          ? 'Refreshing reflection…'
                                          : active.encouragementText,
                                      style: QavahTypography.bodyMd.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: QavahSpacing.gutterMd,
                                    ),
                                    TextField(
                                      controller: _noteController,
                                      maxLines: 2,
                                      textCapitalization:
                                          TextCapitalization.sentences,
                                      decoration: const InputDecoration(
                                        hintText: 'Optional private note for your check-in…',
                                      ),
                                    ),
                                    const SizedBox(
                                      height: QavahSpacing.gutterMd,
                                    ),
                                    Wrap(
                                      spacing: QavahSpacing.gutterSm,
                                      runSpacing: QavahSpacing.gutterSm,
                                      children: [
                                        QavahPillButton(
                                          key: const Key('mood_log_button'),
                                          label: 'Log check-in',
                                          icon: Icons.check,
                                          compact: true,
                                          loading: _saving,
                                          onPressed: () =>
                                              unawaited(_logCheckIn(active)),
                                        ),
                                        QavahPillButton(
                                          label: 'Read chapter',
                                          icon: Icons.menu_book_outlined,
                                          variant:
                                              QavahPillButtonVariant.secondary,
                                          compact: true,
                                          onPressed: () {
                                            ref
                                                .read(
                                                  bibleReaderLocationProvider
                                                      .notifier,
                                                )
                                                .open(
                                                  bookId: active
                                                      .recommendation
                                                      .bookId,
                                                  chapter: active
                                                      .recommendation
                                                      .chapter,
                                                  verse: active
                                                      .recommendation
                                                      .verseStart,
                                                );
                                            context.go(QavahRoutes.bible);
                                          },
                                        ),
                                        QavahPillButton(
                                          label: 'Save verse',
                                          icon: Icons.bookmark_border,
                                          variant:
                                              QavahPillButtonVariant.secondary,
                                          compact: true,
                                          onPressed: () async {
                                            final uid = ref.read(
                                              activeUserIdProvider,
                                            );
                                            await ref
                                                .read(
                                                  savedScriptureRepositoryProvider,
                                                )
                                                .toggleBookmark(
                                                  userId: uid,
                                                  bookId: active
                                                      .recommendation
                                                      .bookId,
                                                  chapter: active
                                                      .recommendation
                                                      .chapter,
                                                  verse: active
                                                      .recommendation
                                                      .verseStart,
                                                );
                                            unawaited(
                                              QavahHaptics.light(
                                                enabled: ref.read(
                                                  hapticsEnabledProvider,
                                                ),
                                              ),
                                            );
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Saved ${active.recommendation.reference}.',
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: QavahSpacing.gutterXl),

                              // Mood History
                              Text(
                                'RECENT CHECK-INS',
                                style: QavahTypography.labelSm.copyWith(
                                  color: colors.onSurfaceVariant,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: QavahSpacing.gutterSm),
                              if (history.isEmpty)
                                const QavahEmptyState(
                                  icon: Icons.history,
                                  title: 'No mood check-ins logged yet',
                                  message: 'Choose a mood and intensity above, then tap Log check-in to record your quiet reflection history.',
                                )
                              else
                                QavahListGroup(
                                  children: [
                                    for (final entry in history.take(15))
                                      ListTile(
                                        leading: Icon(
                                          _moodIcon(entry.moodKey),
                                          color: colors.onSurface,
                                        ),
                                        title: Text(
                                          '${MoodWordCatalog.moodByKey(entry.moodKey).label} · ${entry.intensity}/10',
                                          style: QavahTypography.tabular(
                                            QavahTypography.titleMd.copyWith(
                                              color: colors.onSurface,
                                            ),
                                          ),
                                        ),
                                        subtitle: Text(
                                          entry.personalNote.isNotEmpty
                                              ? entry.personalNote
                                              : entry.encouragementText,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: QavahTypography.bodyMd
                                              .copyWith(
                                                color: colors.onSurfaceVariant,
                                              ),
                                        ),
                                        trailing: IconButton(
                                          tooltip: 'Delete check-in',
                                          icon: Icon(
                                            Icons.delete_outline,
                                            size: 18,
                                            color: colors.onSurfaceVariant,
                                          ),
                                          onPressed: () {
                                            final uid = ref.read(
                                              activeUserIdProvider,
                                            );
                                            unawaited(
                                              ref
                                                  .read(moodRepositoryProvider)
                                                  .deleteCheckIn(
                                                    userId: uid,
                                                    entryId: entry.id,
                                                  ),
                                            );
                                          },
                                        ),
                                      ),
                                  ],
                                ),
                            ],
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
      ),
    );
  }

  ResolvedMoodWord _buildSyncLayer1(
    BibleRepository bibleRepo,
    String moodKey,
    int intensity,
  ) {
    final mood = MoodWordCatalog.moodByKey(moodKey);
    final rec = MoodWordCatalog.resolve(
      moodKey: mood.key,
      intensity: intensity,
    );
    final verses = bibleRepo.getChapter(
      bookId: rec.bookId,
      chapter: rec.chapter,
      translation: 'KJV',
    );
    final matched = verses.where(
      (v) => v.verse >= rec.verseStart && v.verse <= rec.verseEnd,
    );
    final text = matched.isNotEmpty
        ? matched.map((v) => v.text).join(' ')
        : bibleRepo.getScriptureOfTheDay(DateTime.now()).text;

    return ResolvedMoodWord(
      mood: mood,
      intensity: intensity,
      recommendation: rec,
      verifiedVerseText: text,
      encouragementText: rec.pastoralNote,
      usedAiEncouragement: false,
    );
  }
}
