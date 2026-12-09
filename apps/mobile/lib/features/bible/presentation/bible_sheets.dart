import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';

/// 66-book OT / NT Book & Chapter navigator modal sheet.
Future<void> showBibleNavigatorSheet(
  BuildContext context, {
  required BibleRepository bibleRepo,
  required int currentBookId,
  required int currentChapter,
  required void Function(int bookId, int chapter) onSelect,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _BibleNavigatorSheet(
      bibleRepo: bibleRepo,
      currentBookId: currentBookId,
      currentChapter: currentChapter,
      onSelect: onSelect,
    ),
  );
}

class _BibleNavigatorSheet extends StatefulWidget {
  const _BibleNavigatorSheet({
    required this.bibleRepo,
    required this.currentBookId,
    required this.currentChapter,
    required this.onSelect,
  });

  final BibleRepository bibleRepo;
  final int currentBookId;
  final int currentChapter;
  final void Function(int bookId, int chapter) onSelect;

  @override
  State<_BibleNavigatorSheet> createState() => _BibleNavigatorSheetState();
}

class _BibleNavigatorSheetState extends State<_BibleNavigatorSheet> {
  late final List<BibleBook> _allBooks;
  String _testament = 'OT';
  BibleBook? _selectedBook;

  @override
  void initState() {
    super.initState();
    _allBooks = widget.bibleRepo.getBooks();
    _testament = widget.currentBookId <= 39 ? 'OT' : 'NT';
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final books = _allBooks
        .where((b) => b.testament == _testament)
        .toList(growable: false);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.82,
      maxChildSize: 0.95,
      builder: (context, controller) {
        if (_selectedBook != null) {
          final book = _selectedBook!;
          return Padding(
            padding: const EdgeInsets.all(QavahSpacing.pageMargin),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _selectedBook = null),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: Text(
                        '${book.name} · Chapters',
                        style: QavahTypography.headlineMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: QavahSpacing.gutterMd),
                Expanded(
                  child: GridView.builder(
                    controller: controller,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                        ),
                    itemCount: book.chapterCount,
                    itemBuilder: (ctx, idx) {
                      final ch = idx + 1;
                      final active =
                          book.id == widget.currentBookId &&
                          ch == widget.currentChapter;
                      return Material(
                        color: active
                            ? colors.primary
                            : colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(QavahRadii.md),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(QavahRadii.md),
                          onTap: () {
                            Navigator.of(context).pop();
                            widget.onSelect(book.id, ch);
                          },
                          child: Center(
                            child: Text(
                              '$ch',
                              style: QavahTypography.tabular(
                                QavahTypography.titleMd.copyWith(
                                  color: active
                                      ? colors.onPrimary
                                      : colors.onSurface,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(QavahSpacing.pageMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Select book (KJV · 66 books)',
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              QavahSegmentedTabs(
                labels: const ['Old Testament (39)', 'New Testament (27)'],
                selectedIndex: _testament == 'OT' ? 0 : 1,
                onSelected: (i) =>
                    setState(() => _testament = i == 0 ? 'OT' : 'NT'),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Expanded(
                child: ListView.separated(
                  controller: controller,
                  itemCount: books.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: colors.outlineVariant),
                  itemBuilder: (ctx, i) {
                    final b = books[i];
                    return ListTile(
                      title: Text(
                        b.name,
                        style: QavahTypography.titleMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      trailing: Text(
                        '${b.chapterCount} ch',
                        style: QavahTypography.tabular(
                          QavahTypography.labelSm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                      onTap: () => setState(() => _selectedBook = b),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Offline FTS5 search modal for both full KJV Bible (31,102 verses) and
/// Strong's Hebrew & Greek Lexicon (14,197 entries).
Future<void> showBibleSearchSheet(
  BuildContext context, {
  required BibleRepository bibleRepo,
  required void Function(int bookId, int chapter, int verse) onOpenVerse,
  required void Function(StrongsEntry entry) onSelectStrongs,
  int initialTab = 0,
  String initialQuery = '',
}) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _BibleSearchSheet(
      bibleRepo: bibleRepo,
      onOpenVerse: onOpenVerse,
      onSelectStrongs: onSelectStrongs,
      initialTab: initialTab,
      initialQuery: initialQuery,
    ),
  );
}

class _BibleSearchSheet extends StatefulWidget {
  const _BibleSearchSheet({
    required this.bibleRepo,
    required this.onOpenVerse,
    required this.onSelectStrongs,
    required this.initialTab,
    required this.initialQuery,
  });

  final BibleRepository bibleRepo;
  final void Function(int bookId, int chapter, int verse) onOpenVerse;
  final void Function(StrongsEntry entry) onSelectStrongs;
  final int initialTab;
  final String initialQuery;

  @override
  State<_BibleSearchSheet> createState() => _BibleSearchSheetState();
}

class _BibleSearchSheetState extends State<_BibleSearchSheet> {
  late final TextEditingController _queryController;
  late int _tabIndex;
  List<BibleVerse> _verseResults = const [];
  List<StrongsEntry> _strongsResults = const [];

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab;
    _queryController = TextEditingController(text: widget.initialQuery);
    if (widget.initialQuery.trim().isNotEmpty) {
      _runSearch(widget.initialQuery);
    }
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  void _runSearch(String query) {
    setState(() {
      if (_tabIndex == 0) {
        _verseResults = widget.bibleRepo.searchVerses(query, limit: 40);
      } else {
        _strongsResults = widget.bibleRepo.searchStrongs(query, limit: 30);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, controller) => Padding(
        padding: const EdgeInsets.all(QavahSpacing.pageMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Search KJV & Strong’s',
              style: QavahTypography.headlineMd.copyWith(
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterMd),
            QavahSegmentedTabs(
              labels: const ['KJV Verses', 'Strong’s Lexicon'],
              selectedIndex: _tabIndex,
              onSelected: (i) {
                setState(() => _tabIndex = i);
                _runSearch(_queryController.text);
              },
            ),
            const SizedBox(height: QavahSpacing.gutterMd),
            TextField(
              key: const Key('bible_search_input'),
              controller: _queryController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: _tabIndex == 0
                    ? 'Search 31,102 KJV verses (e.g., eagles, shepherd)...'
                    : 'Search Strong’s ID or word (e.g., H6960, G1515, peace)...',
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: _runSearch,
            ),
            const SizedBox(height: QavahSpacing.gutterMd),
            Expanded(
              child: _tabIndex == 0
                  ? ListView.separated(
                      controller: controller,
                      itemCount: _verseResults.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: QavahSpacing.gutterSm),
                      itemBuilder: (ctx, i) {
                        final v = _verseResults[i];
                        return QavahCard(
                          onTap: () {
                            Navigator.of(context).pop();
                            widget.onOpenVerse(v.bookId, v.chapter, v.verse);
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${v.reference} · KJV',
                                style: QavahTypography.titleMd.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                              const SizedBox(height: QavahSpacing.gutterXs),
                              Text(
                                v.text,
                                style: QavahTypography.scriptureMd.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )
                  : ListView.separated(
                      controller: controller,
                      itemCount: _strongsResults.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: QavahSpacing.gutterSm),
                      itemBuilder: (ctx, i) {
                        final s = _strongsResults[i];
                        return QavahCard(
                          onTap: () {
                            Navigator.of(context).pop();
                            widget.onSelectStrongs(s);
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  QavahChip(
                                    label: '${s.strongsId} · ${s.language}',
                                  ),
                                  const SizedBox(width: QavahSpacing.gutterSm),
                                  Expanded(
                                    child: Text(
                                      s.translit,
                                      style: QavahTypography.titleMd.copyWith(
                                        color: colors.onSurface,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    s.lemma,
                                    textDirection: s.isHebrew
                                        ? TextDirection.rtl
                                        : TextDirection.ltr,
                                    style:
                                        (s.isHebrew
                                                ? QavahTypography.hebrewLemma
                                                : QavahTypography.greekLemma)
                                            .copyWith(color: colors.onSurface),
                                  ),
                                ],
                              ),
                              const SizedBox(height: QavahSpacing.gutterXs),
                              Text(
                                s.dictionaryDefinition.isNotEmpty
                                    ? s.dictionaryDefinition
                                    : s.kjvRenderings,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: QavahTypography.bodyMd.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Modal sheet to add a personal verse note or schedule a Scripture meditation.
Future<void> showVerseNoteOrMeditationSheet(
  BuildContext context, {
  required BibleVerse verse,
  required bool isMeditation,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) =>
        _VerseNoteOrMeditationSheet(verse: verse, isMeditation: isMeditation),
  );
}

class _VerseNoteOrMeditationSheet extends ConsumerStatefulWidget {
  const _VerseNoteOrMeditationSheet({
    required this.verse,
    required this.isMeditation,
  });

  final BibleVerse verse;
  final bool isMeditation;

  @override
  ConsumerState<_VerseNoteOrMeditationSheet> createState() =>
      _VerseNoteOrMeditationSheetState();
}

class _VerseNoteOrMeditationSheetState
    extends ConsumerState<_VerseNoteOrMeditationSheet> {
  final _noteController = TextEditingController();
  TimeOfDay? _meditationTime;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.isMeditation) {
      _meditationTime = const TimeOfDay(hour: 16, minute: 0);
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final uid = ref.read(activeUserIdProvider);
      final repo = ref.read(savedScriptureRepositoryProvider);
      if (widget.isMeditation) {
        final mins = _meditationTime == null
            ? null
            : _meditationTime!.hour * 60 + _meditationTime!.minute;
        await repo.saveMeditation(
          userId: uid,
          scriptureRef: widget.verse.reference,
          bookId: widget.verse.bookId,
          chapter: widget.verse.chapter,
          verseStart: widget.verse.verse,
          verseEnd: widget.verse.verse,
          reflectionNote: _noteController.text,
          scheduledMinutes: mins,
        );
      } else {
        if (_noteController.text.trim().isEmpty) return;
        await repo.saveVerseNote(
          userId: uid,
          bookId: widget.verse.bookId,
          chapter: widget.verse.chapter,
          verse: widget.verse.verse,
          noteText: _noteController.text,
        );
      }
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _saving = false);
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.isMeditation
                ? 'Save to meditation · ${widget.verse.reference}'
                : 'Verse note · ${widget.verse.reference}',
            style: QavahTypography.headlineMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          Text(
            '“${widget.verse.text}”',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: QavahTypography.scriptureMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _noteController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: widget.isMeditation
                  ? 'Meditation focus or reflection (optional)'
                  : 'Your verse note',
              hintText: 'Write a quiet reflection...',
            ),
          ),
          if (widget.isMeditation) ...[
            const SizedBox(height: QavahSpacing.gutterMd),
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime:
                      _meditationTime ?? const TimeOfDay(hour: 16, minute: 0),
                );
                if (picked != null) setState(() => _meditationTime = picked);
              },
              icon: const Icon(Icons.schedule, size: 18),
              label: Text(
                _meditationTime == null
                    ? 'Set meditation reminder time'
                    : 'Scheduled: ${PrayerScheduleEngine.formatMinutesOfDay(_meditationTime!.hour * 60 + _meditationTime!.minute)}',
              ),
            ),
          ],
          const SizedBox(height: QavahSpacing.gutterLg),
          QavahPillButton(
            label: widget.isMeditation ? 'Save meditation' : 'Save note',
            expanded: true,
            loading: _saving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
