import 'package:flutter/foundation.dart';
import 'package:qavah_mobile/core/database/scripture_database.dart';

@immutable
class BibleBook {
  const BibleBook({
    required this.id,
    required this.name,
    required this.testament,
    required this.chapterCount,
  });

  final int id;
  final String name;
  final String testament; // OT | NT
  final int chapterCount;
}

@immutable
class BibleVerse {
  const BibleVerse({
    required this.translation,
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    required this.text,
  });

  final String translation;
  final int bookId;
  final String bookName;
  final int chapter;
  final int verse;
  final String text;

  String get reference => '$bookName $chapter:$verse';
}

@immutable
class StrongsEntry {
  const StrongsEntry({
    required this.strongsId,
    required this.language,
    required this.lemma,
    required this.translit,
    required this.pronunciation,
    required this.dictionaryDefinition,
    required this.kjvRenderings,
    required this.derivation,
    this.editorialNote,
    this.isExactVerseLink = false,
  });

  final String strongsId;
  final String language; // Hebrew | Greek
  final String lemma;
  final String translit;
  final String pronunciation;

  /// Original Strong's dictionary definition (clearly distinguished from
  /// [editorialNote] per Section 6.3).
  final String dictionaryDefinition;
  final String kjvRenderings;
  final String derivation;
  final String? editorialNote;
  final bool isExactVerseLink;

  bool get isHebrew => language == 'Hebrew';
}

@immutable
class VerseStrongsLink {
  const VerseStrongsLink({
    required this.bookId,
    required this.chapter,
    required this.verse,
    required this.wordToken,
    required this.strongsId,
    required this.editorialNote,
  });

  final int bookId;
  final int chapter;
  final int verse;
  final String wordToken;
  final String strongsId;
  final String editorialNote;
}

@immutable
class DailyScripturePassage {
  const DailyScripturePassage({
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verseStart,
    required this.verseEnd,
    required this.theme,
    required this.translation,
    required this.text,
  });

  final int bookId;
  final String bookName;
  final int chapter;
  final int verseStart;
  final int verseEnd;
  final String theme;
  final String translation;
  final String text;

  String get reference => verseStart == verseEnd
      ? '$bookName $chapter:$verseStart'
      : '$bookName $chapter:$verseStart–$verseEnd';
}

/// Multi-translation repository interface.
///
/// Launches with verified **KJV (1769)** from the local read-only SQLite
/// database. Licensed translations (e.g. NKJV, AMP, NLT) plug into this same
/// contract via authorized publisher API adapters once licences are secured —
/// never simulated through word replacement.
abstract interface class BibleRepository {
  List<String> get availableTranslations;
  List<BibleBook> getBooks();
  BibleBook? getBook(int bookId);
  List<BibleVerse> getChapter({
    required int bookId,
    required int chapter,
    String translation = 'KJV',
  });
  List<BibleVerse> searchVerses(
    String query, {
    String translation = 'KJV',
    int limit = 50,
  });
  DailyScripturePassage getScriptureOfTheDay(
    DateTime date, {
    String translation = 'KJV',
  });
  List<VerseStrongsLink> getVerseStrongsLinks({
    required int bookId,
    required int chapter,
    int? verse,
  });
  StrongsEntry? getStrongsEntry(
    String strongsId, {
    String? editorialNote,
    bool isExactVerseLink = false,
  });
  List<StrongsEntry> searchStrongs(
    String query, {
    String? languageFilter,
    int limit = 30,
  });
}

class LocalSqliteBibleRepository implements BibleRepository {
  LocalSqliteBibleRepository(this._db);

  final ScriptureDatabase _db;

  @override
  List<String> get availableTranslations => const ['KJV'];

  @override
  List<BibleBook> getBooks() {
    final rows = _db.raw.select(
      'SELECT id, name, testament, chapter_count FROM books ORDER BY id ASC',
    );
    return [
      for (final r in rows)
        BibleBook(
          id: r['id'] as int,
          name: r['name'] as String,
          testament: r['testament'] as String,
          chapterCount: r['chapter_count'] as int,
        ),
    ];
  }

  @override
  BibleBook? getBook(int bookId) {
    final rows = _db.raw.select(
      'SELECT id, name, testament, chapter_count FROM books WHERE id = ?',
      [bookId],
    );
    if (rows.isEmpty) return null;
    final r = rows.first;
    return BibleBook(
      id: r['id'] as int,
      name: r['name'] as String,
      testament: r['testament'] as String,
      chapterCount: r['chapter_count'] as int,
    );
  }

  @override
  List<BibleVerse> getChapter({
    required int bookId,
    required int chapter,
    String translation = 'KJV',
  }) {
    final rows = _db.raw.select(
      '''
      SELECT v.translation, v.book_id, b.name AS book_name, v.chapter, v.verse, v.text
      FROM verses v
      INNER JOIN books b ON b.id = v.book_id
      WHERE v.translation = ? AND v.book_id = ? AND v.chapter = ?
      ORDER BY v.verse ASC
      ''',
      [translation, bookId, chapter],
    );
    return [
      for (final r in rows)
        BibleVerse(
          translation: r['translation'] as String,
          bookId: r['book_id'] as int,
          bookName: r['book_name'] as String,
          chapter: r['chapter'] as int,
          verse: r['verse'] as int,
          text: r['text'] as String,
        ),
    ];
  }

  @override
  List<BibleVerse> searchVerses(
    String query, {
    String translation = 'KJV',
    int limit = 50,
  }) {
    final cleaned = _sanitizeFtsQuery(query);
    if (cleaned.isEmpty) return const [];

    final rows = _db.raw.select(
      '''
      SELECT v.translation, v.book_id, b.name AS book_name, v.chapter, v.verse, v.text
      FROM verses_fts f
      INNER JOIN verses v ON v.id = f.rowid
      INNER JOIN books b ON b.id = v.book_id
      WHERE verses_fts MATCH ? AND v.translation = ?
      ORDER BY v.book_id ASC, v.chapter ASC, v.verse ASC
      LIMIT ?
      ''',
      [cleaned, translation, limit],
    );

    return [
      for (final r in rows)
        BibleVerse(
          translation: r['translation'] as String,
          bookId: r['book_id'] as int,
          bookName: r['book_name'] as String,
          chapter: r['chapter'] as int,
          verse: r['verse'] as int,
          text: r['text'] as String,
        ),
    ];
  }

  @override
  DailyScripturePassage getScriptureOfTheDay(
    DateTime date, {
    String translation = 'KJV',
  }) {
    final countRow = _db.raw.select(
      'SELECT COUNT(*) AS c FROM daily_scriptures',
    );
    final count = (countRow.first['c'] as int?) ?? 1;
    final dayOfYear = date.difference(DateTime(date.year, 1, 1)).inDays;
    final idx = dayOfYear % count;

    final dailyRow = _db.raw
        .select(
          '''
      SELECT d.book_id, b.name AS book_name, d.chapter, d.verse_start, d.verse_end, d.theme
      FROM daily_scriptures d
      INNER JOIN books b ON b.id = d.book_id
      WHERE d.day_index = ?
      ''',
          [idx],
        )
        .first;

    final bookId = dailyRow['book_id'] as int;
    final chapter = dailyRow['chapter'] as int;
    final verseStart = dailyRow['verse_start'] as int;
    final verseEnd = dailyRow['verse_end'] as int;

    final verseRows = _db.raw.select(
      '''
      SELECT text FROM verses
      WHERE translation = ? AND book_id = ? AND chapter = ? AND verse BETWEEN ? AND ?
      ORDER BY verse ASC
      ''',
      [translation, bookId, chapter, verseStart, verseEnd],
    );

    final text = verseRows.map((r) => r['text'] as String).join(' ');
    return DailyScripturePassage(
      bookId: bookId,
      bookName: dailyRow['book_name'] as String,
      chapter: chapter,
      verseStart: verseStart,
      verseEnd: verseEnd,
      theme: dailyRow['theme'] as String,
      translation: translation,
      text: text,
    );
  }

  @override
  List<VerseStrongsLink> getVerseStrongsLinks({
    required int bookId,
    required int chapter,
    int? verse,
  }) {
    final rows = verse == null
        ? _db.raw.select(
            '''
            SELECT book_id, chapter, verse, word_token, strongs_id, editorial_note
            FROM verse_strongs_links
            WHERE book_id = ? AND chapter = ?
            ORDER BY verse ASC, id ASC
            ''',
            [bookId, chapter],
          )
        : _db.raw.select(
            '''
            SELECT book_id, chapter, verse, word_token, strongs_id, editorial_note
            FROM verse_strongs_links
            WHERE book_id = ? AND chapter = ? AND verse = ?
            ORDER BY id ASC
            ''',
            [bookId, chapter, verse],
          );

    return [
      for (final r in rows)
        VerseStrongsLink(
          bookId: r['book_id'] as int,
          chapter: r['chapter'] as int,
          verse: r['verse'] as int,
          wordToken: r['word_token'] as String,
          strongsId: r['strongs_id'] as String,
          editorialNote: r['editorial_note'] as String,
        ),
    ];
  }

  @override
  StrongsEntry? getStrongsEntry(
    String strongsId, {
    String? editorialNote,
    bool isExactVerseLink = false,
  }) {
    final normalized = strongsId.trim().toUpperCase();
    final rows = _db.raw.select(
      '''
      SELECT strongs_id, language, lemma, translit, pronunciation, strongs_def, kjv_def, derivation
      FROM strongs_entries
      WHERE strongs_id = ?
      ''',
      [normalized],
    );
    if (rows.isEmpty) return null;
    final r = rows.first;
    return StrongsEntry(
      strongsId: r['strongs_id'] as String,
      language: r['language'] as String,
      lemma: r['lemma'] as String,
      translit: r['translit'] as String,
      pronunciation: r['pronunciation'] as String,
      dictionaryDefinition: r['strongs_def'] as String,
      kjvRenderings: r['kjv_def'] as String,
      derivation: r['derivation'] as String,
      editorialNote: editorialNote,
      isExactVerseLink: isExactVerseLink,
    );
  }

  @override
  List<StrongsEntry> searchStrongs(
    String query, {
    String? languageFilter,
    int limit = 30,
  }) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];

    // Direct Strong's ID lookup (e.g., H6960, G1515)
    final upper = trimmed.toUpperCase();
    if (RegExp(r'^[HG]\d{1,5}$').hasMatch(upper)) {
      final exact = getStrongsEntry(upper);
      return exact == null ? const [] : [exact];
    }

    final ftsQuery = _sanitizeFtsQuery(trimmed);
    if (ftsQuery.isEmpty) return const [];

    final sql = languageFilter == null
        ? '''
          SELECT s.strongs_id, s.language, s.lemma, s.translit, s.pronunciation,
                 s.strongs_def, s.kjv_def, s.derivation
          FROM strongs_fts f
          INNER JOIN strongs_entries s ON s.rowid = f.rowid
          WHERE strongs_fts MATCH ?
          LIMIT ?
          '''
        : '''
          SELECT s.strongs_id, s.language, s.lemma, s.translit, s.pronunciation,
                 s.strongs_def, s.kjv_def, s.derivation
          FROM strongs_fts f
          INNER JOIN strongs_entries s ON s.rowid = f.rowid
          WHERE strongs_fts MATCH ? AND s.language = ?
          LIMIT ?
          ''';

    final params = languageFilter == null
        ? <Object?>[ftsQuery, limit]
        : <Object?>[ftsQuery, languageFilter, limit];

    final rows = _db.raw.select(sql, params);
    return [
      for (final r in rows)
        StrongsEntry(
          strongsId: r['strongs_id'] as String,
          language: r['language'] as String,
          lemma: r['lemma'] as String,
          translit: r['translit'] as String,
          pronunciation: r['pronunciation'] as String,
          dictionaryDefinition: r['strongs_def'] as String,
          kjvRenderings: r['kjv_def'] as String,
          derivation: r['derivation'] as String,
        ),
    ];
  }

  static String _sanitizeFtsQuery(String input) {
    final tokens = input
        .replaceAll(RegExp(r'[^\w\s]'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .map((t) => '"$t"*')
        .toList();
    return tokens.join(' ');
  }
}
