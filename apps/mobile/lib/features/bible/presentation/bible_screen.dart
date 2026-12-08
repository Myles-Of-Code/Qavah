import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/shell_placeholders.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_list_group.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/bible/presentation/bible_sheets.dart';
import 'package:share_plus/share_plus.dart';

/// Production KJV Bible Reader, Strong's Concordance, Saved Scripture &
/// Meditations screen faithfully implementing `bible_strong_s/code.html`.
class BibleScreen extends ConsumerStatefulWidget {
  const BibleScreen({super.key});

  @override
  ConsumerState<BibleScreen> createState() => _BibleScreenState();
}

class _BibleScreenState extends ConsumerState<BibleScreen> {
  int _tabIndex = 0; // 0 = Reader, 1 = Saved
  String _savedFilter = 'all'; // all | bookmark | highlight | note | meditation
  StrongsEntry? _activeStrongs;

  @override
  Widget build(BuildContext context) {
    final bibleAsync = ref.watch(bibleRepositoryProvider);
    final savedAsync = ref.watch(savedScripturesStreamProvider);
    final meditationsAsync = ref.watch(meditationsStreamProvider);

    final savedItems = savedAsync.value ?? const <SavedScripture>[];
    final meditations = meditationsAsync.value ?? const <Meditation>[];
    final totalSaved = savedItems.length + meditations.length;

    return bibleAsync.when(
      loading: () => const QavahLoadingState(
        message: 'Preparing verified KJV & Strong’s Concordance...',
      ),
      error: (err, _) => QavahPageScroll(
        children: [
          QavahErrorState(
            title: 'Could not open Scripture database',
            message: '$err',
            onRetry: () => ref.invalidate(bibleRepositoryProvider),
          ),
        ],
      ),
      data: (bibleRepo) => QavahPageScroll(
        children: [
          QavahSegmentedTabs(
            labels: ['Reader', 'Saved ($totalSaved)'],
            selectedIndex: _tabIndex,
            onSelected: (index) => setState(() => _tabIndex = index),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          if (_tabIndex == 0)
            _ReaderPanel(
              bibleRepo: bibleRepo,
              savedItems: savedItems,
              activeStrongs: _activeStrongs,
              onSelectStrongs: (entry) =>
                  setState(() => _activeStrongs = entry),
            )
          else
            _SavedPanel(
              bibleRepo: bibleRepo,
              savedItems: savedItems,
              meditations: meditations,
              filter: _savedFilter,
              onFilterChanged: (f) => setState(() => _savedFilter = f),
              onJumpToVerse: (bookId, chapter, verse) {
                ref
                    .read(bibleReaderLocationProvider.notifier)
                    .open(bookId: bookId, chapter: chapter, verse: verse);
                setState(() => _tabIndex = 0);
              },
            ),
        ],
      ),
    );
  }
}

class _ReaderPanel extends ConsumerWidget {
  const _ReaderPanel({
    required this.bibleRepo,
    required this.savedItems,
    required this.activeStrongs,
    required this.onSelectStrongs,
  });

  final BibleRepository bibleRepo;
  final List<SavedScripture> savedItems;
  final StrongsEntry? activeStrongs;
  final ValueChanged<StrongsEntry?> onSelectStrongs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final location = ref.watch(bibleReaderLocationProvider);
    final settings = ref.watch(userSettingsProvider).value;
    final history =
        ref.watch(readingHistoryStreamProvider).value ??
        const <ReadingProgressEntry>[];

    final book = bibleRepo.getBook(location.bookId);
    final verses = bibleRepo.getChapter(
      bookId: location.bookId,
      chapter: location.chapter,
    );
    final chapterLinks = bibleRepo.getVerseStrongsLinks(
      bookId: location.bookId,
      chapter: location.chapter,
    );

    final selectedVerseNum =
        location.selectedVerse ?? (verses.isNotEmpty ? verses.first.verse : 1);
    BibleVerse? selectedVerseObj;
    for (final v in verses) {
      if (v.verse == selectedVerseNum) {
        selectedVerseObj = v;
        break;
      }
    }

    final fontSize = settings?.bibleFontSize ?? 20.0;
    final lineHeight = settings?.bibleLineSpacing ?? 1.6;
    final showVerseNumbers = settings?.showVerseNumbers ?? true;

    final bookmarkedVerses = savedItems
        .where(
          (s) =>
              s.bookId == location.bookId &&
              s.chapter == location.chapter &&
              s.kind == 'bookmark',
        )
        .map((s) => s.verseStart)
        .toSet();
    final highlightedVerses = savedItems
        .where(
          (s) =>
              s.bookId == location.bookId &&
              s.chapter == location.chapter &&
              s.kind == 'highlight',
        )
        .map((s) => s.verseStart)
        .toSet();

    // Auto-select first verified Strong's link for the active verse if none chosen
    StrongsEntry? displayedStrongs = activeStrongs;
    if (displayedStrongs == null && selectedVerseObj != null) {
      final linksForVerse = chapterLinks
          .where((l) => l.verse == selectedVerseObj!.verse)
          .toList();
      if (linksForVerse.isNotEmpty) {
        final firstLink = linksForVerse.first;
        displayedStrongs = bibleRepo.getStrongsEntry(
          firstLink.strongsId,
          editorialNote: firstLink.editorialNote,
          isExactVerseLink: true,
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Book/Chapter selector + Search + Verified KJV badge
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Material(
                  color: colors.surfaceContainer,
                  shape: StadiumBorder(
                    side: BorderSide(color: colors.outlineVariant),
                  ),
                  child: InkWell(
                    key: const Key('bible_book_selector'),
                    customBorder: const StadiumBorder(),
                    onTap: () => showBibleNavigatorSheet(
                      context,
                      bibleRepo: bibleRepo,
                      currentBookId: location.bookId,
                      currentChapter: location.chapter,
                      onSelect: (bId, ch) {
                        onSelectStrongs(null);
                        ref
                            .read(bibleReaderLocationProvider.notifier)
                            .open(bookId: bId, chapter: ch);
                      },
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: QavahSpacing.gutterLg,
                        vertical: QavahSpacing.gutterSm,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              '${book?.name ?? 'Bible'} ${location.chapter}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: QavahTypography.headlineMd.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: QavahSpacing.gutterXs),
                          Icon(
                            Icons.expand_more,
                            size: 20,
                            color: colors.onSurface,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: QavahSpacing.gutterSm),
            const QavahChip(label: 'KJV', selected: true),
            const SizedBox(width: QavahSpacing.gutterXs),
            QavahIconPillButton(
              key: const Key('bible_search_button'),
              icon: Icons.search,
              semanticLabel: 'Search KJV Bible and Strongs',
              onPressed: () => showBibleSearchSheet(
                context,
                bibleRepo: bibleRepo,
                onOpenVerse: (bId, ch, v) {
                  onSelectStrongs(null);
                  ref
                      .read(bibleReaderLocationProvider.notifier)
                      .open(bookId: bId, chapter: ch, verse: v);
                },
                onSelectStrongs: onSelectStrongs,
              ),
            ),
          ],
        ),

        // Continue reading strip if reading history exists
        if (history.isNotEmpty) ...[
          const SizedBox(height: QavahSpacing.gutterSm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Text(
                  'Recent: ',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                for (final h in history.take(4)) ...[
                  Padding(
                    padding: const EdgeInsets.only(
                      right: QavahSpacing.gutterXs,
                    ),
                    child: QavahChip(
                      label:
                          '${bibleRepo.getBook(h.bookId)?.name ?? ''} ${h.chapter}',
                      onTap: () {
                        onSelectStrongs(null);
                        ref
                            .read(bibleReaderLocationProvider.notifier)
                            .open(
                              bookId: h.bookId,
                              chapter: h.chapter,
                              verse: h.lastVerse,
                            );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],

        const SizedBox(height: QavahSpacing.gutterMd),

        // Scripture Passage Container
        QavahCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final verse in verses)
                _VerseTile(
                  verse: verse,
                  isSelected: verse.verse == selectedVerseObj?.verse,
                  isBookmarked: bookmarkedVerses.contains(verse.verse),
                  isHighlighted: highlightedVerses.contains(verse.verse),
                  fontSize: fontSize,
                  lineHeight: lineHeight,
                  showVerseNumbers: showVerseNumbers,
                  strongsLinks: chapterLinks
                      .where((l) => l.verse == verse.verse)
                      .toList(growable: false),
                  onTapVerse: () {
                    onSelectStrongs(null);
                    ref
                        .read(bibleReaderLocationProvider.notifier)
                        .selectVerse(verse.verse);
                  },
                  onTapStrongsLink: (link) {
                    ref
                        .read(bibleReaderLocationProvider.notifier)
                        .selectVerse(verse.verse);
                    final entry = bibleRepo.getStrongsEntry(
                      link.strongsId,
                      editorialNote: link.editorialNote,
                      isExactVerseLink: true,
                    );
                    onSelectStrongs(entry);
                  },
                ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: QavahSpacing.gutterSm,
                runSpacing: QavahSpacing.gutterSm,
                children: [
                  QavahPillButton(
                    label: 'Prev',
                    icon: Icons.chevron_left,
                    variant: QavahPillButtonVariant.secondary,
                    compact: true,
                    onPressed: location.chapter > 1
                        ? () {
                            onSelectStrongs(null);
                            ref
                                .read(bibleReaderLocationProvider.notifier)
                                .open(
                                  bookId: location.bookId,
                                  chapter: location.chapter - 1,
                                );
                          }
                        : null,
                  ),
                  Text(
                    'Ch. ${location.chapter} / ${book?.chapterCount ?? 1}',
                    style: QavahTypography.tabular(
                      QavahTypography.labelSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  QavahPillButton(
                    label: 'Next',
                    icon: Icons.chevron_right,
                    variant: QavahPillButtonVariant.secondary,
                    compact: true,
                    onPressed:
                        (book != null && location.chapter < book.chapterCount)
                        ? () {
                            onSelectStrongs(null);
                            ref
                                .read(bibleReaderLocationProvider.notifier)
                                .open(
                                  bookId: location.bookId,
                                  chapter: location.chapter + 1,
                                );
                          }
                        : null,
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: QavahSpacing.gutterMd),

        // Strong's Concordance Lexicon Card (clearly separating dictionary def & editorial note)
        if (displayedStrongs != null) ...[
          _StrongsLexiconCard(
            entry: displayedStrongs,
            onBrowseFullLexicon: () => showBibleSearchSheet(
              context,
              bibleRepo: bibleRepo,
              initialTab: 1,
              onOpenVerse: (bId, ch, v) => ref
                  .read(bibleReaderLocationProvider.notifier)
                  .open(bookId: bId, chapter: ch, verse: v),
              onSelectStrongs: onSelectStrongs,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
        ] else ...[
          QavahCard(
            onTap: () => showBibleSearchSheet(
              context,
              bibleRepo: bibleRepo,
              initialTab: 1,
              onOpenVerse: (bId, ch, v) => ref
                  .read(bibleReaderLocationProvider.notifier)
                  .open(bookId: bId, chapter: ch, verse: v),
              onSelectStrongs: onSelectStrongs,
            ),
            child: Row(
              children: [
                Icon(Icons.translate, size: 20, color: colors.onSurface),
                const SizedBox(width: QavahSpacing.gutterMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Search Strong’s Concordance',
                        style: QavahTypography.titleMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        '14,197 verified Hebrew & Greek lexicon entries (Open Scriptures CC-BY-SA)',
                        style: QavahTypography.labelSm.copyWith(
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
          const SizedBox(height: QavahSpacing.gutterMd),
        ],

        // 4-Button Verse Action Bar matching `bible_strong_s/code.html`
        if (selectedVerseObj != null)
          _VerseActionBar(
            verse: selectedVerseObj,
            isBookmarked: bookmarkedVerses.contains(selectedVerseObj.verse),
            isHighlighted: highlightedVerses.contains(selectedVerseObj.verse),
            onBookmark: () {
              final uid = ref.read(activeUserIdProvider);
              ref
                  .read(savedScriptureRepositoryProvider)
                  .toggleBookmark(
                    userId: uid,
                    bookId: selectedVerseObj!.bookId,
                    chapter: selectedVerseObj.chapter,
                    verse: selectedVerseObj.verse,
                  );
            },
            onHighlight: () {
              final uid = ref.read(activeUserIdProvider);
              ref
                  .read(savedScriptureRepositoryProvider)
                  .toggleHighlight(
                    userId: uid,
                    bookId: selectedVerseObj!.bookId,
                    chapter: selectedVerseObj.chapter,
                    verse: selectedVerseObj.verse,
                    strongsId: displayedStrongs?.strongsId,
                  );
            },
            onNote: () => showVerseNoteOrMeditationSheet(
              context,
              verse: selectedVerseObj!,
              isMeditation: false,
            ),
            onMeditate: () => showVerseNoteOrMeditationSheet(
              context,
              verse: selectedVerseObj!,
              isMeditation: true,
            ),
            onShare: () {
              final text =
                  '“${selectedVerseObj!.text}” — ${selectedVerseObj.reference} (KJV)';
              SharePlus.instance.share(ShareParams(text: text));
            },
          ),
      ],
    );
  }
}

class _VerseTile extends StatelessWidget {
  const _VerseTile({
    required this.verse,
    required this.isSelected,
    required this.isBookmarked,
    required this.isHighlighted,
    required this.fontSize,
    required this.lineHeight,
    required this.showVerseNumbers,
    required this.strongsLinks,
    required this.onTapVerse,
    required this.onTapStrongsLink,
  });

  final BibleVerse verse;
  final bool isSelected;
  final bool isBookmarked;
  final bool isHighlighted;
  final double fontSize;
  final double lineHeight;
  final bool showVerseNumbers;
  final List<VerseStrongsLink> strongsLinks;
  final VoidCallback onTapVerse;
  final ValueChanged<VerseStrongsLink> onTapStrongsLink;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final baseStyle = QavahTypography.scriptureLg.copyWith(
      fontSize: fontSize,
      height: lineHeight,
      color: colors.onSurface,
    );

    return GestureDetector(
      onTap: onTapVerse,
      child: Container(
        margin: const EdgeInsets.only(bottom: QavahSpacing.gutterSm),
        padding: isSelected || isHighlighted
            ? const EdgeInsets.all(QavahSpacing.gutterMd)
            : const EdgeInsets.symmetric(vertical: QavahSpacing.gutterXs),
        decoration: isSelected || isHighlighted
            ? BoxDecoration(
                color: isSelected
                    ? colors.surfaceContainer
                    : colors.surfaceContainerHigh.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(QavahRadii.md),
                border: Border.all(
                  color: isSelected
                      ? colors.outlineVariant
                      : Colors.transparent,
                ),
              )
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  if (showVerseNumbers)
                    TextSpan(
                      text: '${verse.verse} ',
                      style: QavahTypography.tabular(
                        QavahTypography.labelSm.copyWith(
                          color: isSelected
                              ? colors.primary
                              : colors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  TextSpan(text: verse.text, style: baseStyle),
                  if (isBookmarked)
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Icon(
                          Icons.bookmark,
                          size: 14,
                          color: colors.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (strongsLinks.isNotEmpty) ...[
              const SizedBox(height: QavahSpacing.gutterXs),
              Wrap(
                spacing: QavahSpacing.gutterXs,
                runSpacing: QavahSpacing.gutterXs,
                children: [
                  for (final link in strongsLinks)
                    QavahChip(
                      label: '${link.wordToken} · ${link.strongsId}',
                      icon: Icons.translate,
                      onTap: () => onTapStrongsLink(link),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StrongsLexiconCard extends StatelessWidget {
  const _StrongsLexiconCard({
    required this.entry,
    required this.onBrowseFullLexicon,
  });

  final StrongsEntry entry;
  final VoidCallback onBrowseFullLexicon;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              QavahChip(
                label: '${entry.strongsId} · ${entry.language}',
                icon: Icons.translate,
              ),
              const SizedBox(width: QavahSpacing.gutterSm),
              Expanded(
                child: Text(
                  entry.translit,
                  style: QavahTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              Text(
                entry.lemma,
                textDirection: entry.isHebrew
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                style:
                    (entry.isHebrew
                            ? QavahTypography.hebrewLemma
                            : QavahTypography.greekLemma)
                        .copyWith(color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          Text(
            'Strong’s Dictionary Definition',
            style: QavahTypography.labelSm.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            entry.dictionaryDefinition.isNotEmpty
                ? entry.dictionaryDefinition
                : entry.kjvRenderings,
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (entry.kjvRenderings.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterSm),
            Text(
              'KJV Renderings: ${entry.kjvRenderings}',
              style: QavahTypography.labelSm.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          if (entry.editorialNote != null &&
              entry.editorialNote!.isNotEmpty) ...[
            const SizedBox(height: QavahSpacing.gutterSm),
            Text(
              'Editorial Note: ${entry.editorialNote}',
              style: QavahTypography.bodyMd.copyWith(color: colors.onSurface),
            ),
          ],
          const SizedBox(height: QavahSpacing.gutterSm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Source: Open Scriptures Strong’s (CC-BY-SA)',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              TextButton(
                onPressed: onBrowseFullLexicon,
                child: Text(
                  'Search lexicon',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w600,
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

class _VerseActionBar extends StatelessWidget {
  const _VerseActionBar({
    required this.verse,
    required this.isBookmarked,
    required this.isHighlighted,
    required this.onBookmark,
    required this.onHighlight,
    required this.onNote,
    required this.onMeditate,
    required this.onShare,
  });

  final BibleVerse verse;
  final bool isBookmarked;
  final bool isHighlighted;
  final VoidCallback onBookmark;
  final VoidCallback onHighlight;
  final VoidCallback onNote;
  final VoidCallback onMeditate;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    Widget action(
      Key key,
      IconData icon,
      String label,
      VoidCallback onTap, {
      bool active = false,
    }) {
      return Expanded(
        child: Material(
          color: active ? colors.primary : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(QavahRadii.md),
          child: InkWell(
            key: key,
            borderRadius: BorderRadius.circular(QavahRadii.md),
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: QavahSpacing.gutterSm,
                horizontal: QavahSpacing.gutterXs,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(QavahRadii.md),
                border: Border.all(
                  color: active ? colors.primary : colors.outlineVariant,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 18,
                    color: active ? colors.onPrimary : colors.onSurface,
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: QavahTypography.labelSm.copyWith(
                        color: active ? colors.onPrimary : colors.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            action(
              const Key('verse_action_bookmark'),
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              'Bookmark',
              onBookmark,
              active: isBookmarked,
            ),
            const SizedBox(width: QavahSpacing.gutterXs),
            action(
              const Key('verse_action_highlight'),
              Icons.border_color_outlined,
              'Highlight',
              onHighlight,
              active: isHighlighted,
            ),
            const SizedBox(width: QavahSpacing.gutterXs),
            action(
              const Key('verse_action_note'),
              Icons.edit_note,
              'Note',
              onNote,
            ),
            const SizedBox(width: QavahSpacing.gutterXs),
            action(
              const Key('verse_action_meditate'),
              Icons.spa_outlined,
              'Meditate',
              onMeditate,
            ),
            const SizedBox(width: QavahSpacing.gutterXs),
            action(
              const Key('verse_action_share'),
              Icons.ios_share,
              'Share',
              onShare,
            ),
          ],
        ),
      ],
    );
  }
}

class _SavedPanel extends ConsumerWidget {
  const _SavedPanel({
    required this.bibleRepo,
    required this.savedItems,
    required this.meditations,
    required this.filter,
    required this.onFilterChanged,
    required this.onJumpToVerse,
  });

  final BibleRepository bibleRepo;
  final List<SavedScripture> savedItems;
  final List<Meditation> meditations;
  final String filter;
  final ValueChanged<String> onFilterChanged;
  final void Function(int bookId, int chapter, int verse) onJumpToVerse;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = QavahColors.of(context);
    final uid = ref.read(activeUserIdProvider);

    final filteredSaved = filter == 'meditation'
        ? const <SavedScripture>[]
        : savedItems
              .where((s) => filter == 'all' || s.kind == filter)
              .toList(growable: false);
    final filteredMeditations = (filter == 'all' || filter == 'meditation')
        ? meditations
        : const <Meditation>[];

    final totalCount = savedItems.length + meditations.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: QavahSpacing.gutterXs,
          runSpacing: QavahSpacing.gutterXs,
          children: [
            QavahChip(
              label: 'All ($totalCount)',
              selected: filter == 'all',
              onTap: () => onFilterChanged('all'),
            ),
            QavahChip(
              label: 'Bookmarks',
              selected: filter == 'bookmark',
              onTap: () => onFilterChanged('bookmark'),
            ),
            QavahChip(
              label: 'Highlights',
              selected: filter == 'highlight',
              onTap: () => onFilterChanged('highlight'),
            ),
            QavahChip(
              label: 'Notes',
              selected: filter == 'note',
              onTap: () => onFilterChanged('note'),
            ),
            QavahChip(
              label: 'Meditations',
              selected: filter == 'meditation',
              onTap: () => onFilterChanged('meditation'),
            ),
          ],
        ),
        const SizedBox(height: QavahSpacing.gutterLg),
        if (filteredSaved.isEmpty && filteredMeditations.isEmpty)
          const QavahEmptyState(
            icon: Icons.bookmark_border,
            title: 'Nothing saved here yet',
            message: 'Tap any verse in the KJV Reader to bookmark, highlight, write a note, or schedule a Scripture meditation.',
          )
        else
          QavahListGroup(
            children: [
              for (final m in filteredMeditations)
                ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          m.scriptureRef,
                          style: QavahTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      Text(
                        'Meditation',
                        style: QavahTypography.labelSm.copyWith(
                          color: colors.tertiary,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    [
                      if (m.scheduledMinutes != null)
                        'Scheduled ${PrayerScheduleEngine.formatMinutesOfDay(m.scheduledMinutes!)}',
                      if (m.reflectionNote.isNotEmpty) m.reflectionNote,
                    ].join(' · '),
                    style: QavahTypography.bodyMd.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, size: 18),
                    onPressed: () => ref
                        .read(savedScriptureRepositoryProvider)
                        .deleteMeditation(userId: uid, id: m.id),
                  ),
                  onTap: () => onJumpToVerse(m.bookId, m.chapter, m.verseStart),
                ),
              for (final s in filteredSaved)
                ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${bibleRepo.getBook(s.bookId)?.name ?? 'Book ${s.bookId}'} ${s.chapter}:${s.verseStart}',
                          style: QavahTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      Text(
                        '${s.kind[0].toUpperCase()}${s.kind.substring(1)} · ${s.translation}',
                        style: QavahTypography.labelSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  subtitle: s.noteText.isNotEmpty
                      ? Text(
                          s.noteText,
                          style: QavahTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        )
                      : null,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, size: 18),
                    onPressed: () => ref
                        .read(savedScriptureRepositoryProvider)
                        .deleteSavedItem(userId: uid, id: s.id),
                  ),
                  onTap: () => onJumpToVerse(s.bookId, s.chapter, s.verseStart),
                ),
            ],
          ),
      ],
    );
  }
}
