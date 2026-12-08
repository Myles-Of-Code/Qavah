import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';

void main() {
  late QavahDatabase db;

  setUp(() {
    db = QavahDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'starts completely empty for a new user with zero seed/mock records',
    () async {
      expect(await db.select(db.prayers).get(), isEmpty);
      expect(await db.select(db.fastingPlans).get(), isEmpty);
      expect(await db.select(db.journalEntries).get(), isEmpty);
      expect(await db.select(db.calendarEvents).get(), isEmpty);
      expect(await db.select(db.savedScriptures).get(), isEmpty);
      expect(await db.select(db.moodEntries).get(), isEmpty);
    },
  );

  test('persists and updates UserSettingsTable cleanly', () async {
    await db.upsertSettings(
      const UserSettingsTableCompanion(
        userId: Value('local_device'),
        themeMode: Value('dark'),
        firstDayOfWeek: Value(7),
        updatedAt: Value(1700000000000),
      ),
    );

    final loaded = await db.getSettings('local_device');
    expect(loaded, isNotNull);
    expect(loaded!.themeMode, 'dark');
    expect(loaded.firstDayOfWeek, 7);
    expect(loaded.defaultTranslation, 'KJV');
    expect(loaded.journalCloudSyncOptIn, isFalse);
  });

  test('enqueues, orders, retries, and clears SyncOutboxEntries', () async {
    final coordinator = SyncCoordinator(database: db);

    final id1 = await coordinator.enqueueMutation(
      userId: 'uid-1',
      entityType: 'prayers',
      entityId: 'p-1',
      operation: 'upsert',
      payload: {'title': 'Dawn Watch'},
      nowEpochMs: 1000,
    );
    final id2 = await coordinator.enqueueMutation(
      userId: 'uid-1',
      entityType: 'journal_entries',
      entityId: 'j-1',
      operation: 'upsert',
      payload: {'title': 'Reflection'},
      nowEpochMs: 2000,
    );

    final pending = await db.getPendingOutbox(
      userId: 'uid-1',
      nowEpochMs: 3000,
    );
    expect(pending.map((e) => e.id).toList(), [id1, id2]);

    await db.markOutboxFailure(
      id: id1,
      nextRetryCount: 1,
      nextRetryAtMs: 10000,
      errorMessage: 'offline',
    );

    final eligibleNow = await db.getPendingOutbox(
      userId: 'uid-1',
      nowEpochMs: 5000,
    );
    expect(eligibleNow.map((e) => e.id).toList(), [id2]);

    await db.clearAllLocalData();
    expect(await db.select(db.syncOutboxEntries).get(), isEmpty);
  });
}
