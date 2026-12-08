import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/database/scripture_database.dart';
import 'package:qavah_mobile/core/native/notification_service.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/core/native/widget_sync_service.dart';
import 'package:qavah_mobile/core/observability/crash_reporter.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/calendar/presentation/calendar_journal_screen.dart';
import 'package:qavah_mobile/features/home/presentation/home_screen.dart';
import 'package:qavah_mobile/features/mood/presentation/mood_word_screen.dart';
import 'package:qavah_mobile/features/prayer/presentation/prayer_fasting_screen.dart';
import 'package:qavah_mobile/features/profile/data/personal_data_service.dart';
import 'package:qavah_mobile/features/settings/presentation/settings_screen.dart';

class _SpyNotificationService extends QavahNotificationService {
  _SpyNotificationService({required super.database})
    : super(permissionService: QavahPermissionService());

  int cancelAllCount = 0;

  @override
  Future<void> cancelAll() async {
    cancelAllCount += 1;
    await super.cancelAll();
  }
}

class _SpyWidgetSyncService extends WidgetSyncService {
  int clearSnapshotCount = 0;

  @override
  Future<void> clearSnapshot() async {
    clearSnapshotCount += 1;
  }
}

class _SpyAuthRepository implements AuthRepository {
  int deleteAccountCount = 0;

  @override
  QavahAuthUser? get currentUser => const QavahAuthUser(
    uid: 'user-e2e',
    email: 'grace@example.com',
    displayName: 'Grace',
    emailVerified: true,
    providerIds: ['password'],
  );

  @override
  Stream<QavahAuthUser?> authStateChanges() => Stream.value(currentUser);

  @override
  Future<void> deleteAccount() async {
    deleteAccountCount += 1;
  }

  @override
  Future<QavahAuthUser> registerWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) => throw UnimplementedError();

  @override
  Future<void> sendEmailVerification() async {}

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<QavahAuthUser> signInWithEmail({
    required String email,
    required String password,
  }) => throw UnimplementedError();

  @override
  Future<QavahAuthUser> signInWithGoogle() => throw UnimplementedError();

  @override
  Future<void> signOut() async {}

  @override
  Future<Map<String, Object?>?> verifyUserProfileRead() async => null;
}

void main() {
  late Directory tempDir;
  late ScriptureDatabase scriptureDb;
  late LocalSqliteBibleRepository bibleRepo;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('qavah_phase8_');
    final gzBytes = await File('assets/db/qavah_scripture.db.gz').readAsBytes();
    final dbPath = '${tempDir.path}/qavah_scripture.db';
    await File(dbPath).writeAsBytes(gzip.decode(gzBytes));
    scriptureDb = ScriptureDatabase.openFile(dbPath);
    bibleRepo = LocalSqliteBibleRepository(scriptureDb);
  });

  tearDownAll(() async {
    scriptureDb.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('QavahCrashReporter scrubs PII, tokens, UIDs, and private spiritual fields', () {
    const raw =
        'Sync failed for grace@example.com uid=abc123XYZ Authorization: Bearer eyJhbGciOi.token123 journal=My deeply personal reflection prayerBody=Private plea';
    final scrubbed = QavahCrashReporter.scrubMessage(raw);

    expect(scrubbed, isNot(contains('grace@example.com')));
    expect(scrubbed, isNot(contains('abc123XYZ')));
    expect(scrubbed, isNot(contains('eyJhbGciOi.token123')));
    expect(scrubbed, isNot(contains('My deeply personal reflection')));
    expect(scrubbed, isNot(contains('Private plea')));
    expect(scrubbed, contains('[REDACTED_EMAIL]'));
    expect(scrubbed, contains('[REDACTED_TOKEN]'));
    expect(scrubbed, contains('[REDACTED_UID]'));
    expect(scrubbed, contains('[REDACTED_PRIVATE_CONTENT]'));

    final huge = 'A' * 600;
    expect(QavahCrashReporter.scrubMessage(huge), endsWith('…[TRUNCATED]'));
  });

  test('Journey 12: Export JSON -> Wipe local DB -> Import/Restore round-trip fidelity', () async {
    final db = QavahDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    const uid = 'user-e2e';
    final nowMs = DateTime.utc(2026, 12, 8, 8, 0).millisecondsSinceEpoch;

    await db
        .into(db.prayers)
        .insert(
          PrayersCompanion.insert(
            id: 'p-1',
            userId: uid,
            title: 'Morning Watch',
            timeOfDayMinutes: 360,
            recurrenceRule: const Value('daily'),
            createdAt: nowMs,
            updatedAt: nowMs,
          ),
        );
    await db
        .into(db.journalEntries)
        .insert(
          JournalEntriesCompanion.insert(
            id: 'j-1',
            userId: uid,
            title: 'Gratitude Note',
            body: 'Thankful for steady peace today.',
            entryDateIso: '2026-12-08',
            createdAt: nowMs,
            updatedAt: nowMs,
          ),
        );
    await db
        .into(db.moodEntries)
        .insert(
          MoodEntriesCompanion.insert(
            id: 'm-1',
            userId: uid,
            moodKey: 'peaceful',
            intensity: 8,
            verifiedScriptureId: 'KJV:19:23:1-3',
            encouragementText: 'Rest in the Shepherd’s quiet presence.',
            createdAt: nowMs,
            updatedAt: nowMs,
          ),
        );

    final service = PersonalDataService(database: db);
    final archive = await service.buildBackupArchive(
      userId: uid,
      appVersion: '1.0.0+1',
    );
    final json = archive.toPrettyJson();

    // Wipe local database completely
    await db.clearAllLocalData();
    expect(await db.select(db.prayers).get(), isEmpty);
    expect(await db.select(db.journalEntries).get(), isEmpty);
    expect(await db.select(db.moodEntries).get(), isEmpty);

    // Import back into the wiped database
    final restoredCount = await service.importFromJson(
      userId: uid,
      rawJson: json,
    );
    expect(restoredCount, 3);
    expect((await db.select(db.prayers).get()).single.title, 'Morning Watch');
    expect(
      (await db.select(db.journalEntries).get()).single.body,
      'Thankful for steady peace today.',
    );
    expect((await db.select(db.moodEntries).get()).single.moodKey, 'peaceful');
  });

  testWidgets(
    'Journey 13: Account Deletion cancels alarms, wipes widget snapshot, clears Drift DB, and calls deleteAccount()',
    (tester) async {
      tester.view.physicalSize = const Size(420, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final db = QavahDatabase(NativeDatabase.memory());
      final spyNotifications = _SpyNotificationService(database: db);
      final spyWidget = _SpyWidgetSyncService();
      final spyAuth = _SpyAuthRepository();

      final nowMs = DateTime.utc(2026, 12, 8).millisecondsSinceEpoch;
      await db
          .into(db.prayers)
          .insert(
            PrayersCompanion.insert(
              id: 'p-del',
              userId: 'user-e2e',
              title: 'Evening Watch',
              timeOfDayMinutes: 1200,
              recurrenceRule: const Value('daily'),
              createdAt: nowMs,
              updatedAt: nowMs,
            ),
          );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qavahDatabaseProvider.overrideWithValue(db),
            notificationServiceProvider.overrideWithValue(spyNotifications),
            widgetSyncServiceProvider.overrideWithValue(spyWidget),
            authRepositoryProvider.overrideWithValue(spyAuth),
            appVersionProvider.overrideWith((_) async => '1.0.0+1'),
          ],
          child: MaterialApp(
            theme: QavahTheme.light(),
            home: const SettingsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open Privacy Policy legal reader first and verify non-placeholder copy
      final privacyTile = find.byKey(const Key('settings_privacy_policy_tile'));
      await tester.scrollUntilVisible(
        privacyTile,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(privacyTile);
      await tester.pumpAndSettle();
      expect(find.text('1. Spiritual Privacy First'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // Now trigger Delete Account and confirm
      final deleteTile = find.byKey(const Key('settings_delete_account_tile'));
      await tester.scrollUntilVisible(
        deleteTile,
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(deleteTile);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('confirm_delete_account_button')));
      await tester.pumpAndSettle();

      expect(spyNotifications.cancelAllCount, 1);
      expect(spyWidget.clearSnapshotCount, 1);
      expect(spyAuth.deleteAccountCount, 1);
      expect(await tester.runAsync(() => db.select(db.prayers).get()), isEmpty);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    },
  );

  testWidgets(
    'Accessibility & narrow viewport (320px @ 1.3x text scale) renders zero overflows across core screens',
    (tester) async {
      tester.view.physicalSize = const Size(320, 740);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final db = QavahDatabase(NativeDatabase.memory());

      Future<void> pumpScreen(Widget child) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              qavahDatabaseProvider.overrideWithValue(db),
              bibleRepositoryProvider.overrideWith((_) async => bibleRepo),
              appVersionProvider.overrideWith((_) async => '1.0.0+1'),
            ],
            child: MaterialApp(
              theme: QavahTheme.light(),
              builder: (ctx, c) => MediaQuery(
                data: MediaQuery.of(ctx)
                    .copyWith(textScaler: const TextScaler.linear(1.3)),
                child: c!,
              ),
              home: child,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      await pumpScreen(const Scaffold(body: HomeScreen()));
      await pumpScreen(const Scaffold(body: PrayerFastingScreen()));
      await pumpScreen(const Scaffold(body: CalendarJournalScreen()));
      await pumpScreen(const MoodWordScreen());
      await pumpScreen(const SettingsScreen());

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(db.close);
    },
  );
}
