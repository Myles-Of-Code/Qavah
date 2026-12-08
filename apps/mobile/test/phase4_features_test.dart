import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/bible/data/saved_scripture_repository.dart';
import 'package:qavah_mobile/features/bible/presentation/bible_screen.dart';
import 'package:qavah_mobile/features/fasting/data/fasting_repository.dart';
import 'package:qavah_mobile/features/journal/data/journal_repository.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';
import 'package:qavah_mobile/features/profile/data/personal_data_service.dart';
import 'package:qavah_mobile/features/settings/presentation/settings_screen.dart';

class _StubBibleRepository implements BibleRepository {
  @override
  List<String> get availableTranslations => const ['KJV'];

  @override
  List<BibleBook> getBooks() => const [
    BibleBook(id: 23, name: 'Isaiah', testament: 'OT', chapterCount: 66),
  ];

  @override
  BibleBook? getBook(int bookId) => const BibleBook(
    id: 23,
    name: 'Isaiah',
    testament: 'OT',
    chapterCount: 66,
  );

  @override
  List<BibleVerse> getChapter({
    required int bookId,
    required int chapter,
    String translation = 'KJV',
  }) => const [
    BibleVerse(
      translation: 'KJV',
      bookId: 23,
      bookName: 'Isaiah',
      chapter: 40,
      verse: 31,
      text: 'But they that wait upon the LORD shall renew their strength; they shall mount up with wings as eagles; they shall run, and not be weary; and they shall walk, and not faint.',
    ),
  ];

  @override
  List<BibleVerse> searchVerses(
    String query, {
    String translation = 'KJV',
    int limit = 50,
  }) => getChapter(bookId: 23, chapter: 40);

  @override
  DailyScripturePassage getScriptureOfTheDay(
    DateTime date, {
    String translation = 'KJV',
  }) => const DailyScripturePassage(
    bookId: 23,
    bookName: 'Isaiah',
    chapter: 40,
    verseStart: 31,
    verseEnd: 31,
    theme: 'Strength in Waiting',
    translation: 'KJV',
    text: 'But they that wait upon the LORD shall renew their strength.',
  );

  @override
  List<VerseStrongsLink> getVerseStrongsLinks({
    required int bookId,
    required int chapter,
    int? verse,
  }) => const [
    VerseStrongsLink(
      bookId: 23,
      chapter: 40,
      verse: 31,
      wordToken: 'wait',
      strongsId: 'H6960',
      editorialNote: 'Qavah editorial note: active hopeful expectation.',
    ),
  ];

  @override
  StrongsEntry? getStrongsEntry(
    String strongsId, {
    String? editorialNote,
    bool isExactVerseLink = false,
  }) => StrongsEntry(
    strongsId: 'H6960',
    language: 'Hebrew',
    lemma: 'קָוָה',
    translit: 'qâvâh',
    pronunciation: 'kaw-vaw',
    dictionaryDefinition: 'to bind together; expect, wait.',
    kjvRenderings: 'wait, look, patiently',
    derivation: 'a primitive root',
    editorialNote: editorialNote,
    isExactVerseLink: isExactVerseLink,
  );

  @override
  List<StrongsEntry> searchStrongs(
    String query, {
    String? languageFilter,
    int limit = 30,
  }) => [getStrongsEntry('H6960')!];
}

void main() {
  group('Phase 4 Drift repositories & data integrity', () {
    late QavahDatabase db;
    late SyncCoordinator sync;

    setUp(() {
      db = QavahDatabase(NativeDatabase.memory());
      sync = SyncCoordinator(database: db, firestore: null);
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'prayer CRUD, completion toggle, and safe journal FK cleanup on delete',
      () async {
        final prayerRepo = PrayerRepository(
          database: db,
          syncCoordinator: sync,
        );
        final journalRepo = JournalRepository(
          database: db,
          syncCoordinator: sync,
        );

        final prayerId = await prayerRepo.savePrayer(
          userId: 'u1',
          title: 'Morning Watch',
          description: 'Quiet intercession',
          timeOfDayMinutes: 360,
          recurrenceRule: 'daily',
        );

        final entryId = await journalRepo.saveEntry(
          userId: 'u1',
          title: 'Peace in the morning',
          body: 'Reflected on Isaiah 40:31.',
          entryDateIso: '2026-04-01',
          linkedPrayerId: prayerId,
          cloudSyncOptIn: false,
        );

        // Private journal must stay strictly device-local when opt-in is false
        final outboxBefore = await db.getPendingOutbox(
          userId: 'u1',
          nowEpochMs: DateTime.now().toUtc().millisecondsSinceEpoch + 60000,
        );
        expect(
          outboxBefore.any((o) => o.entityType == 'journal_entries'),
          isFalse,
        );

        final completed = await prayerRepo.toggleCompletion(
          userId: 'u1',
          prayerId: prayerId,
          dateIso: '2026-04-01',
        );
        expect(completed, isTrue);

        await prayerRepo.deletePrayer(userId: 'u1', prayerId: prayerId);

        // Journal entry survives with nullified linkedPrayerId
        final entries = await journalRepo.watchEntries('u1').first;
        expect(entries.length, 1);
        expect(entries.single.id, entryId);
        expect(entries.single.linkedPrayerId, isNull);
      },
    );

    test('fasting date-range edits warn on destructive narrowing and preserve surviving notes', () async {
      final fastRepo = FastingRepository(database: db, syncCoordinator: sync);
      final planId = await fastRepo.createPlan(
        userId: 'u1',
        title: 'Daniel Fast',
        fastingType: 'Daniel Fast',
        startDateIso: '2026-05-01',
        endDateIso: '2026-05-05',
      );

      final days = await fastRepo.getDaysForPlan(planId);
      expect(days.length, 5);

      await fastRepo.updateDayCheckIn(
        userId: 'u1',
        dayId: days[1].id, // 2026-05-02 (will survive)
        completed: true,
        personalNote: 'Grateful focus on day 2',
      );
      await fastRepo.updateDayCheckIn(
        userId: 'u1',
        dayId: days[4].id, // 2026-05-05 (will be dropped)
        completed: true,
        personalNote: 'Day 5 note',
      );

      final impact = await fastRepo.inspectDateEditImpact(
        fastingPlanId: planId,
        newStartDateIso: '2026-05-01',
        newEndDateIso: '2026-05-03',
      );
      expect(impact.requiresDestructiveWarning, isTrue);
      expect(impact.droppedDatesWithUserNotes, const ['2026-05-05']);

      await fastRepo.updatePlan(
        userId: 'u1',
        planId: planId,
        title: 'Daniel Fast',
        fastingType: 'Daniel Fast',
        startDateIso: '2026-05-01',
        endDateIso: '2026-05-03',
      );

      final updatedDays = await fastRepo.getDaysForPlan(planId);
      expect(updatedDays.length, 3);
      final day2 = updatedDays.firstWhere((d) => d.dateIso == '2026-05-02');
      expect(day2.completed, isTrue);
      expect(day2.personalNote, 'Grateful focus on day 2');
    });

    test(
      'PersonalDataService JSON export & import round-trips into a fresh DB',
      () async {
        final prayerRepo = PrayerRepository(
          database: db,
          syncCoordinator: sync,
        );
        final journalRepo = JournalRepository(
          database: db,
          syncCoordinator: sync,
        );
        final savedRepo = SavedScriptureRepository(
          database: db,
          syncCoordinator: sync,
        );

        await prayerRepo.savePrayer(
          userId: 'u1',
          title: 'Noon Pause',
          description: 'Thanksgiving',
          timeOfDayMinutes: 720,
          recurrenceRule: 'daily',
        );
        await journalRepo.saveEntry(
          userId: 'u1',
          title: 'Stillness',
          body: 'God is faithful.',
          entryDateIso: '2026-04-02',
          linkedScriptureRef: 'Psalm 23:1',
          cloudSyncOptIn: false,
        );
        await savedRepo.toggleBookmark(
          userId: 'u1',
          bookId: 23,
          chapter: 40,
          verse: 31,
        );

        final service = PersonalDataService(database: db);
        final archive = await service.buildBackupArchive(
          userId: 'u1',
          appVersion: '1.0.0',
        );
        final jsonStr = archive.toPrettyJson();

        final targetDb = QavahDatabase(NativeDatabase.memory());
        addTearDown(targetDb.close);

        final targetService = PersonalDataService(database: targetDb);
        final restored = await targetService.importFromJson(
          userId: 'u2',
          rawJson: jsonStr,
        );
        expect(restored, 3);

        final restoredPrayers = await targetDb.select(targetDb.prayers).get();
        final restoredJournals = await targetDb
            .select(targetDb.journalEntries)
            .get();
        final restoredSaved = await targetDb
            .select(targetDb.savedScriptures)
            .get();
        expect(restoredPrayers.single.title, 'Noon Pause');
        expect(restoredJournals.single.title, 'Stillness');
        expect(restoredSaved.single.bookId, 23);
      },
    );
  });

  group('Phase 4 interactive UI checks', () {
    testWidgets(
      'BibleScreen bookmarks verses and shows Strong\'s distinction',
      (tester) async {
        tester.view.physicalSize = const Size(420, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final db = QavahDatabase(NativeDatabase.memory());

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              qavahDatabaseProvider.overrideWithValue(db),
              bibleRepositoryProvider.overrideWith(
                (ref) async => _StubBibleRepository(),
              ),
            ],
            child: MaterialApp(
              theme: QavahTheme.light(),
              home: const Scaffold(body: BibleScreen()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('KJV'), findsOneWidget);
        expect(find.textContaining('wait upon the LORD'), findsOneWidget);
        expect(find.textContaining('H6960'), findsWidgets);

        final bookmarkBtn = find.byKey(const Key('verse_action_bookmark'));
        await tester.tap(bookmarkBtn);
        await tester.pumpAndSettle();

        expect(find.text('Saved (1)'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(db.close);
      },
    );

    testWidgets(
      'SettingsScreen persists verse numbers and journal cloud sync',
      (tester) async {
        tester.view.physicalSize = const Size(420, 2200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final db = QavahDatabase(NativeDatabase.memory());

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              qavahDatabaseProvider.overrideWithValue(db),
              appVersionProvider.overrideWith((ref) async => '1.0.0 (4)'),
            ],
            child: MaterialApp(
              theme: QavahTheme.light(),
              home: const SettingsScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final verseSwitch = find.byKey(
          const Key('settings_verse_numbers_switch'),
        );
        await tester.tap(verseSwitch);
        await tester.pumpAndSettle();

        final cloudSwitch = find.byKey(
          const Key('settings_journal_cloud_sync_switch'),
        );
        await tester.tap(cloudSwitch);
        await tester.pumpAndSettle();

        final saved = await tester.runAsync(
          () => db.getSettings('local_device'),
        );
        expect(saved?.showVerseNumbers, isFalse);
        expect(saved?.journalCloudSyncOptIn, isTrue);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(db.close);
      },
    );
  });
}
