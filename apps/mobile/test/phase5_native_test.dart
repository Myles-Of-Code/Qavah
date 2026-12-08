import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/native/biometric_lock_service.dart';
import 'package:qavah_mobile/core/native/chime_audio_service.dart';
import 'package:qavah_mobile/core/native/device_calendar_service.dart';
import 'package:qavah_mobile/core/native/notification_service.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/core/native/widget_sync_service.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/features/calendar/data/calendar_repository.dart';
import 'package:qavah_mobile/features/calendar/presentation/calendar_journal_screen.dart';
import 'package:qavah_mobile/features/fasting/data/fasting_repository.dart';
import 'package:qavah_mobile/features/journal/data/journal_repository.dart';
import 'package:qavah_mobile/features/notifications/presentation/notifications_screen.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';

class _FakeBiometricService implements BiometricLockService {
  _FakeBiometricService({this.available = true, this.shouldPass = true});

  final bool available;
  final bool shouldPass;
  int calls = 0;

  @override
  Future<bool> isDeviceAuthAvailable() async => available;

  @override
  Future<bool> authenticate({required String reason}) async {
    calls++;
    return shouldPass;
  }
}

class _FakeCalendarPlatform implements DeviceCalendarPlatform {
  final Map<String, Map<String, Object?>> stored = {};
  int _nextId = 100;

  @override
  Future<List<AndroidCalendarInfo>> listWritableCalendars() async => const [
    AndroidCalendarInfo(
      id: '1',
      name: 'Personal',
      accountName: 'user@qavah.app',
      isPrimary: true,
    ),
  ];

  @override
  Future<String?> upsertEvent({
    required String calendarId,
    String? existingEventId,
    required String title,
    required String description,
    required int startEpochMs,
    required int endEpochMs,
    required bool allDay,
  }) async {
    final id = (existingEventId != null && stored.containsKey(existingEventId))
        ? existingEventId
        : '${_nextId++}';
    stored[id] = {'title': title, 'description': description};
    return id;
  }

  @override
  Future<bool> deleteEvent(String eventId) async {
    return stored.remove(eventId) != null;
  }
}

void main() {
  test(
    'bundled CC0 reminder chime WAV files exist in assets and Android raw',
    () {
      for (final chime in QavahChimeCatalog.chimes.where((c) => !c.isSilent)) {
        final assetFile = File(chime.assetPath!);
        final rawFile = File(
          p.join(
            'android',
            'app',
            'src',
            'main',
            'res',
            'raw',
            '${chime.key}.wav',
          ),
        );
        expect(
          assetFile.existsSync(),
          isTrue,
          reason: '${assetFile.path} missing',
        );
        expect(rawFile.existsSync(), isTrue, reason: '${rawFile.path} missing');

        final bytes = assetFile.readAsBytesSync();
        expect(bytes.length, greaterThan(44));
        expect(String.fromCharCodes(bytes.sublist(0, 4)), 'RIFF');
        expect(String.fromCharCodes(bytes.sublist(8, 12)), 'WAVE');
      }
    },
  );

  test('QavahNotificationService schedules deterministic IDs and persists to Drift', () async {
    final db = QavahDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final sync = SyncCoordinator(database: db, firestore: null);
    final prayerRepo = PrayerRepository(database: db, syncCoordinator: sync);

    final id1 = QavahNotificationService.deterministicId(
      'prayer::abc::2026-06-01',
    );
    final id2 = QavahNotificationService.deterministicId(
      'prayer::abc::2026-06-01',
    );
    expect(id1, id2);
    expect(id1, greaterThan(0));
    expect(
      QavahNotificationService.channelIdFor(
        category: 'prayers',
        soundKey: 'morning_bell',
      ),
      'qavah_prayers_morning_bell',
    );

    const tap = NotificationTapAction(
      route: '/prayer',
      sourceType: 'prayer',
      sourceId: 'p1',
      dateIso: '2026-06-01',
    );
    final reparsed = NotificationTapAction.parse(
      tap.encodePayload(),
      actionId: QavahNotificationService.actionCompletePrayer,
    );
    expect(reparsed?.route, '/prayer');
    expect(reparsed?.sourceId, 'p1');
    expect(reparsed?.actionId, QavahNotificationService.actionCompletePrayer);

    await prayerRepo.savePrayer(
      userId: 'u1',
      title: 'Evening Watch',
      description: 'Thanksgiving',
      timeOfDayMinutes: 20 * 60,
      recurrenceRule: 'daily',
      reminderMinutesBefore: 10,
      soundKey: 'gentle_chime',
      reminderEnabled: true,
    );

    final prayers = await prayerRepo.watchPrayers('u1').first;
    final notifService = QavahNotificationService(
      database: db,
      permissionService: QavahPermissionService(),
    );
    addTearDown(notifService.dispose);

    final today = DateTime.now();
    final todayMorning = DateTime(today.year, today.month, today.day, 8, 0);
    final scheduled = await notifService.rescheduleAll(
      notificationsEnabled: true,
      prayers: prayers,
      exceptions: const [],
      completions: const [],
      fastingPlans: const [],
      meditations: const [],
      nowOverride: todayMorning,
    );
    expect(scheduled, greaterThanOrEqualTo(7));

    final stored = await db.select(db.scheduledReminders).get();
    expect(stored.length, scheduled);

    // Disabling notifications clears all scheduled reminders cleanly
    final afterDisable = await notifService.rescheduleAll(
      notificationsEnabled: false,
      prayers: prayers,
      exceptions: const [],
      completions: const [],
      fastingPlans: const [],
      meditations: const [],
    );
    expect(afterDisable, 0);
    expect(await db.select(db.scheduledReminders).get(), isEmpty);
  });

  test('WidgetSyncService builds signed-out privacy wipe and 3-slot JSON snapshot', () async {
    final signedOut = jsonDecode(
      WidgetSyncService.buildSnapshotJson(
        isSignedIn: false,
        prayers: const [],
        exceptions: const [],
        completions: const [],
        now: DateTime(2026, 6, 1, 9, 0),
      ),
    ) as Map<String, dynamic>;
    expect(signedOut['isSignedIn'], isFalse);
    expect(signedOut.containsKey('nextTitle'), isFalse);

    final db = QavahDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final sync = SyncCoordinator(database: db, firestore: null);
    final prayerRepo = PrayerRepository(database: db, syncCoordinator: sync);

    final p1 = await prayerRepo.savePrayer(
      userId: 'u1',
      title: 'Dawn Watch',
      description: '',
      timeOfDayMinutes: 5 * 60 + 30,
      recurrenceRule: 'daily',
    );
    await prayerRepo.savePrayer(
      userId: 'u1',
      title: 'Midday Intercession',
      description: '',
      timeOfDayMinutes: 12 * 60,
      recurrenceRule: 'daily',
    );
    await prayerRepo.savePrayer(
      userId: 'u1',
      title: 'Evening Peace',
      description: '',
      timeOfDayMinutes: 21 * 60 + 30,
      recurrenceRule: 'daily',
    );
    final today = DateTime.now();
    final todayIso =
        '${today.year.toString().padLeft(4, '0')}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    await prayerRepo.toggleCompletion(
      userId: 'u1',
      prayerId: p1,
      dateIso: todayIso,
    );

    final prayers = await prayerRepo.watchPrayers('u1').first;
    final completions = await prayerRepo.watchCompletions('u1').first;

    final raw = WidgetSyncService.buildSnapshotJson(
      isSignedIn: true,
      prayers: prayers,
      exceptions: const [],
      completions: completions,
      now: DateTime(today.year, today.month, today.day, 11, 35),
    );
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    expect(decoded['isSignedIn'], isTrue);
    expect(decoded['nextTitle'], 'Midday Intercession');
    final slots = decoded['slots'] as List<dynamic>;
    expect(slots.length, 3);
    expect((slots[0] as Map)['status'], 'completed');
    expect((slots[1] as Map)['status'], 'next');
    expect((slots[2] as Map)['status'], 'upcoming');
  });

  test('DeviceCalendarService deduplicates re-syncs and respects Keep vs Remove policy', () async {
    final db = QavahDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final sync = SyncCoordinator(database: db, firestore: null);
    final calRepo = CalendarRepository(database: db, syncCoordinator: sync);
    final fastRepo = FastingRepository(database: db, syncCoordinator: sync);
    final platform = _FakeCalendarPlatform();
    final service = DeviceCalendarService(database: db, platform: platform);

    await calRepo.saveEvent(
      userId: 'u1',
      title: 'Midweek Fellowship',
      category: 'Fellowship',
      dateIso: '2026-06-03',
      startMinutes: 18 * 60,
    );
    await fastRepo.createPlan(
      userId: 'u1',
      title: '3-Day Daniel Fast',
      fastingType: 'Daniel Fast',
      startDateIso: '2026-06-04',
      endDateIso: '2026-06-06',
    );

    final events = await calRepo.watchEvents('u1').first;
    final fasts = await fastRepo.watchPlans('u1').first;

    final firstCount = await service.syncToDeviceCalendar(
      userId: 'u1',
      calendarId: '1',
      events: events,
      fastingPlans: fasts,
    );
    expect(firstCount, 2);
    expect(platform.stored.length, 2);

    // Re-sync must update in-place with zero duplicates
    final secondCount = await service.syncToDeviceCalendar(
      userId: 'u1',
      calendarId: '1',
      events: events,
      fastingPlans: fasts,
    );
    expect(secondCount, 2);
    expect(platform.stored.length, 2);

    // Disable with removeCreatedEvents = true removes all Qavah entries
    final removed = await service.disableSync(
      userId: 'u1',
      removeCreatedEvents: true,
    );
    expect(removed, 2);
    expect(platform.stored, isEmpty);
  });

  testWidgets(
    'CalendarJournalScreen hides journal behind biometric lock until unlocked',
    (tester) async {
      tester.view.physicalSize = const Size(420, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final db = QavahDatabase(NativeDatabase.memory());
      final sync = SyncCoordinator(database: db, firestore: null);
      final journalRepo = JournalRepository(
        database: db,
        syncCoordinator: sync,
      );
      final fakeBio = _FakeBiometricService(available: true, shouldPass: true);

      await tester.runAsync(() async {
        await db.upsertSettings(
          const UserSettingsTableCompanion(
            userId: Value('local_device'),
            biometricJournalLock: Value(true),
            updatedAt: Value(1),
          ),
        );
        await journalRepo.saveEntry(
          userId: 'local_device',
          title: 'Secret Morning Prayer Note',
          body: 'Personal reflection text',
          entryDateIso: '2026-06-01',
          cloudSyncOptIn: false,
        );
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qavahDatabaseProvider.overrideWithValue(db),
            biometricLockServiceProvider.overrideWithValue(fakeBio),
          ],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const Scaffold(body: CalendarJournalScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Private journal content MUST NOT be visible while locked
      expect(
        find.byKey(const Key('journal_biometric_locked_card')),
        findsOneWidget,
      );
      expect(find.text('Secret Morning Prayer Note'), findsNothing);

      // Unlock with biometrics reveals private reflection
      await tester.tap(find.text('Unlock journal'));
      await tester.pumpAndSettle();

      expect(fakeBio.calls, 1);
      expect(find.text('Secret Morning Prayer Note'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    },
  );

  testWidgets('NotificationsScreen renders filters and scheduled reminders', (
    tester,
  ) async {
    final db = QavahDatabase(NativeDatabase.memory());
    await tester.runAsync(() async {
      await db
          .into(db.scheduledReminders)
          .insert(
            ScheduledRemindersCompanion.insert(
              id: 'rem_1',
              sourceType: 'prayer',
              sourceId: 'p1',
              notificationId: 42,
              nextTriggerEpochMs: DateTime.now()
                  .add(const Duration(hours: 2))
                  .millisecondsSinceEpoch,
              soundKey: const Value('morning_bell'),
              active: const Value(true),
            ),
          );
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [qavahDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: QavahTheme.light(),
          home: const NotificationsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Prayers'), findsOneWidget);
    expect(
      find.byKey(const Key('send_test_notification_button')),
      findsOneWidget,
    );
    expect(find.textContaining('Morning Bell'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(db.close);
  });
}
