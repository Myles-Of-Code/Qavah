import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/database/scripture_database.dart';
import 'package:qavah_mobile/core/native/google_calendar_service.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/calendar/data/calendar_repository.dart';
import 'package:qavah_mobile/features/fasting/data/fasting_repository.dart';
import 'package:qavah_mobile/features/mood/presentation/mood_word_screen.dart';
import 'package:qavah_mobile/features/prayer_circle/data/prayer_circle_repository.dart';
import 'package:qavah_mobile/features/prayer_circle/presentation/prayer_circle_screen.dart';

class _FakeGoogleCalendarApi implements GoogleCalendarApiClient {
  final Map<String, Map<String, Object?>> events = {};
  int _seq = 1;

  @override
  Future<String?> requestAccessToken() async => 'fake-oauth-token';

  @override
  Future<String?> upsertPrimaryEvent({
    required String accessToken,
    String? existingEventId,
    required String summary,
    required String description,
    required DateTime start,
    required DateTime end,
    required bool allDay,
  }) async {
    final id = (existingEventId != null && events.containsKey(existingEventId))
        ? existingEventId
        : 'gcal_${_seq++}';
    events[id] = {'summary': summary, 'description': description};
    return id;
  }

  @override
  Future<bool> deletePrimaryEvent({
    required String accessToken,
    required String eventId,
  }) async {
    return events.remove(eventId) != null;
  }
}

class _FakePrayerCircleRepository implements PrayerCircleRepository {
  final _circlesCtrl = StreamController<List<PrayerCircleSummary>>.broadcast();
  final _reqCtrl = StreamController<List<CirclePrayerRequestItem>>.broadcast();
  final _blockedCtrl = StreamController<Set<String>>.broadcast();

  final List<PrayerCircleSummary> _circles = [
    const PrayerCircleSummary(
      id: 'c1',
      name: 'Morning Watch Circle',
      description: 'Daily shared prayer',
      visibility: 'public',
      memberCount: 12,
      streakDays: 9,
      prayingTodayCount: 4,
      isMember: true,
    ),
  ];

  final List<CirclePrayerRequestItem> _requests = [
    CirclePrayerRequestItem(
      id: 'r1',
      circleId: 'c1',
      body: 'Praying for steady peace before a family conversation.',
      isAnonymous: true,
      authorDisplayName: 'Anonymous',
      prayedCount: 5,
      hasPrayed: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
  ];

  final Set<String> _blocked = <String>{};
  bool? lastPostedAnonymous;
  int prayedToggleCalls = 0;

  @override
  Stream<List<PrayerCircleSummary>> watchPublicCircles(
    String currentUid,
  ) async* {
    yield List.of(_circles);
    yield* _circlesCtrl.stream;
  }

  @override
  Stream<List<CirclePrayerRequestItem>> watchCircleRequests({
    required String circleId,
    required String currentUid,
  }) async* {
    yield List.of(_requests);
    yield* _reqCtrl.stream;
  }

  @override
  Stream<Set<String>> watchBlockedUsers(String currentUid) async* {
    yield Set.of(_blocked);
    yield* _blockedCtrl.stream;
  }

  @override
  Future<String> createCircle({
    required String name,
    required String description,
    required String visibility,
  }) async => 'c2';

  @override
  Future<String> createInviteCode(String circleId) async => 'QAV-ABCD-2345';

  @override
  Future<String> redeemInviteCode(String inviteCode) async => 'c1';

  @override
  Future<void> joinPublicCircle(String circleId) async {}

  @override
  Future<void> leaveCircle(String circleId) async {}

  @override
  Future<void> postRequest({
    required String circleId,
    required String body,
    required bool isAnonymous,
  }) async {
    lastPostedAnonymous = isAnonymous;
    _requests.insert(
      0,
      CirclePrayerRequestItem(
        id: 'r_new',
        circleId: circleId,
        body: body,
        isAnonymous: isAnonymous,
        authorDisplayName: isAnonymous ? 'Anonymous' : 'Daniel Moyo',
        authorUid: isAnonymous ? null : 'uid-1',
        prayedCount: 0,
        hasPrayed: false,
        createdAt: DateTime.now(),
      ),
    );
    _reqCtrl.add(List.of(_requests));
  }

  @override
  Future<bool> togglePrayed({
    required String circleId,
    required String requestId,
  }) async {
    prayedToggleCalls++;
    return true;
  }

  @override
  Future<void> reportRequest({
    required String circleId,
    required String requestId,
    required String reason,
  }) async {}

  @override
  Future<void> blockUser({
    required String currentUid,
    required String targetUid,
  }) async {
    _blocked.add(targetUid);
    _blockedCtrl.add(Set.of(_blocked));
  }

  void dispose() {
    unawaited(_circlesCtrl.close());
    unawaited(_reqCtrl.close());
    unawaited(_blockedCtrl.close());
  }
}

void main() {
  late Directory sharedTempDir;
  late ScriptureDatabase sharedScriptureDb;
  late LocalSqliteBibleRepository sharedBibleRepo;

  setUpAll(() async {
    sharedTempDir = await Directory.systemTemp.createTemp('qavah_mood_kjv_');
    final gz = File(p.join('assets', 'db', 'qavah_scripture.db.gz'));
    final dbPath = p.join(sharedTempDir.path, 'qavah_scripture.db');
    await File(dbPath).writeAsBytes(gzip.decode(await gz.readAsBytes()));
    sharedScriptureDb = ScriptureDatabase.openFile(dbPath);
    sharedBibleRepo = LocalSqliteBibleRepository(sharedScriptureDb);
  });

  tearDownAll(() async {
    sharedScriptureDb.close();
    if (sharedTempDir.existsSync()) {
      await sharedTempDir.delete(recursive: true);
    }
  });

  test('every MoodWordCatalog entry resolves to verbatim KJV text in bundled SQLite', () async {
    for (final rec in MoodWordCatalog.recommendations) {
      final verses = sharedBibleRepo.getChapter(
        bookId: rec.bookId,
        chapter: rec.chapter,
      );
      final matched = verses.where(
        (v) => v.verse >= rec.verseStart && v.verse <= rec.verseEnd,
      );
      expect(
        matched,
        isNotEmpty,
        reason: 'Missing KJV verse for ${rec.id} (${rec.reference})',
      );
      final strongs = sharedBibleRepo.getStrongsEntry(rec.strongsId);
      expect(
        strongs,
        isNotNull,
        reason: 'Missing Strongs ${rec.strongsId} for ${rec.id}',
      );
    }
  });

  test(
    'GoogleCalendarService deduplicates re-syncs and respects Remove policy',
    () async {
      final db = QavahDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final sync = SyncCoordinator(database: db, firestore: null);
      final calRepo = CalendarRepository(database: db, syncCoordinator: sync);
      final fastRepo = FastingRepository(database: db, syncCoordinator: sync);
      final fakeApi = _FakeGoogleCalendarApi();
      final service = GoogleCalendarService(database: db, apiClient: fakeApi);

      await calRepo.saveEvent(
        userId: 'u1',
        title: 'Evening Worship',
        category: 'Worship',
        dateIso: '2026-12-10',
        startMinutes: 19 * 60,
      );
      await fastRepo.createPlan(
        userId: 'u1',
        title: 'Seeking Fast',
        fastingType: 'Partial Fast',
        startDateIso: '2026-12-11',
        endDateIso: '2026-12-13',
      );

      final events = await calRepo.watchEvents('u1').first;
      final fasts = await fastRepo.watchPlans('u1').first;

      final first = await service.syncEventsAndFasts(
        userId: 'u1',
        accessToken: 'tok',
        events: events,
        fastingPlans: fasts,
      );
      expect(first, 2);
      expect(fakeApi.events.length, 2);

      // Re-syncing updates in place with zero duplicates
      final second = await service.syncEventsAndFasts(
        userId: 'u1',
        accessToken: 'tok',
        events: events,
        fastingPlans: fasts,
      );
      expect(second, 2);
      expect(fakeApi.events.length, 2);

      final removed = await service.disableSync(
        userId: 'u1',
        removeCreatedEvents: true,
        accessToken: 'tok',
      );
      expect(removed, 2);
      expect(fakeApi.events, isEmpty);
    },
  );

  testWidgets(
    'MoodWordScreen selects mood + 1..10 dial and logs check-in to Drift',
    (tester) async {
      tester.view.physicalSize = const Size(420, 1800);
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
              (ref) async => sharedBibleRepo,
            ),
          ],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const MoodWordScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('mood_tile_weary')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('intensity_dial_9')));
      await tester.pumpAndSettle();

      expect(find.text('9 / 10 · Deep'), findsOneWidget);
      expect(find.text('Isaiah 40:29–31'), findsOneWidget);

      final logBtn = find.byKey(const Key('mood_log_button'));
      await tester.ensureVisible(logBtn);
      await tester.pumpAndSettle();
      await tester.tap(logBtn);
      await tester.pumpAndSettle();

      expect(find.text('Weary · 9/10'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    },
  );

  testWidgets(
    'PrayerCircleScreen posts anonymous request and toggles I prayed',
    (tester) async {
      tester.view.physicalSize = const Size(420, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final db = QavahDatabase(NativeDatabase.memory());
      final fakeRepo = _FakePrayerCircleRepository();
      addTearDown(fakeRepo.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qavahDatabaseProvider.overrideWithValue(db),
            prayerCircleRepositoryProvider.overrideWithValue(fakeRepo),
          ],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const PrayerCircleScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('9-day circle streak'), findsOneWidget);
      expect(find.text('Anonymous'), findsWidgets);

      await tester.enterText(
        find.byKey(const Key('circle_request_input')),
        'Asking for strength and clarity this week.',
      );
      await tester.tap(find.byKey(const Key('circle_share_request_button')));
      await tester.pumpAndSettle();

      expect(fakeRepo.lastPostedAnonymous, isTrue);
      expect(
        find.text('Asking for strength and clarity this week.'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('circle_pray_btn_r1')));
      await tester.pumpAndSettle();
      expect(fakeRepo.prayedToggleCalls, 1);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    },
  );
}
