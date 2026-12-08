import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:qavah_mobile/core/database/scripture_database.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';

void main() {
  late Directory tempDir;
  late ScriptureDatabase db;
  late LocalSqliteBibleRepository repo;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('qavah_scripture_test_');
    final gzFile = File(p.join('assets', 'db', 'qavah_scripture.db.gz'));
    expect(
      gzFile.existsSync(),
      isTrue,
      reason: 'Bundled assets/db/qavah_scripture.db.gz must exist',
    );

    final decompressed = gzip.decode(await gzFile.readAsBytes());
    final dbPath = p.join(tempDir.path, 'qavah_scripture.db');
    await File(dbPath).writeAsBytes(decompressed, flush: true);

    db = ScriptureDatabase.openFile(dbPath);
    repo = LocalSqliteBibleRepository(db);
  });

  tearDownAll(() async {
    db.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'bundles complete 66-book KJV 1769 with zero simulated translations',
    () {
      expect(repo.availableTranslations, const ['KJV']);

      final books = repo.getBooks();
      expect(books.length, 66);
      expect(books.where((b) => b.testament == 'OT').length, 39);
      expect(books.where((b) => b.testament == 'NT').length, 27);
      expect(books.first.name, 'Genesis');
      expect(books.first.chapterCount, 50);
      expect(books.last.name, 'Revelation');
      expect(books.last.chapterCount, 22);

      final totalChapters = books.fold<int>(
        0,
        (sum, b) => sum + b.chapterCount,
      );
      expect(totalChapters, 1189);

      final countRow = db.raw.select('SELECT COUNT(*) AS c FROM verses');
      expect(countRow.first['c'], 31102);
    },
  );

  test('verifies verbatim KJV 1769 anchor passages', () {
    final gen1 = repo.getChapter(bookId: 1, chapter: 1);
    expect(
      gen1.first.text,
      'In the beginning God created the heaven and the earth.',
    );

    final ps23 = repo.getChapter(bookId: 19, chapter: 23);
    expect(
      ps23.first.text,
      'A Psalm of David. The Lord is my shepherd; I shall not want.',
    );

    final isa40 = repo.getChapter(bookId: 23, chapter: 40);
    final isa40v31 = isa40.firstWhere((v) => v.verse == 31);
    expect(
      isa40v31.text,
      contains('But they that wait upon the Lord shall renew their strength'),
    );

    final john3 = repo.getChapter(bookId: 43, chapter: 3);
    final john3v16 = john3.firstWhere((v) => v.verse == 16);
    expect(
      john3v16.text,
      contains(
        'For God so loved the world, that he gave his only begotten Son',
      ),
    );

    final phil4 = repo.getChapter(bookId: 50, chapter: 4);
    final phil4v6 = phil4.firstWhere((v) => v.verse == 6);
    expect(
      phil4v6.text,
      contains('Be careful for nothing; but in every thing'),
    );
  });

  test('FTS5 KJV search and Scripture of the Day return verified verses', () {
    final results = repo.searchVerses('wait upon the LORD');
    expect(results, isNotEmpty);
    expect(
      results.any(
        (v) => v.bookName == 'Isaiah' && v.chapter == 40 && v.verse == 31,
      ),
      isTrue,
    );

    final daily1 = repo.getScriptureOfTheDay(DateTime(2026, 1, 1));
    final daily2 = repo.getScriptureOfTheDay(DateTime(2026, 1, 2));
    expect(daily1.text, isNotEmpty);
    expect(daily1.translation, 'KJV');
    expect(daily2.text, isNotEmpty);
    expect(daily1.reference, isNot(equals(daily2.reference)));
  });

  test("bundles complete Strong's Hebrew & Greek lexicon with FTS5 and verse links", () {
    final hebrewCount = db.raw
        .select(
          "SELECT COUNT(*) AS c FROM strongs_entries WHERE language = 'Hebrew'",
        )
        .first['c'];
    final greekCount = db.raw
        .select(
          "SELECT COUNT(*) AS c FROM strongs_entries WHERE language = 'Greek'",
        )
        .first['c'];

    expect(hebrewCount, 8674);
    expect(greekCount, 5523);

    final h6960 = repo.getStrongsEntry('H6960');
    expect(h6960, isNotNull);
    expect(h6960!.language, 'Hebrew');
    expect(h6960.lemma, isNotEmpty);
    expect(h6960.dictionaryDefinition, isNotEmpty);

    final g1515 = repo.getStrongsEntry('G1515');
    expect(g1515, isNotNull);
    expect(g1515!.language, 'Greek');
    expect(g1515.dictionaryDefinition.toLowerCase(), contains('peace'));

    final searchPeace = repo.searchStrongs('peace', languageFilter: 'Greek');
    expect(searchPeace.any((e) => e.strongsId == 'G1515'), isTrue);

    final links = repo.getVerseStrongsLinks(bookId: 23, chapter: 40, verse: 31);
    expect(links.any((l) => l.strongsId == 'H6960'), isTrue);
    final qavahLink = links.firstWhere((l) => l.strongsId == 'H6960');
    expect(qavahLink.editorialNote, isNotEmpty);
  });
}
