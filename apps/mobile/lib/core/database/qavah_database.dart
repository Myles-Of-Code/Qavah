import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:qavah_mobile/core/database/tables.dart';

part 'qavah_database.g.dart';

/// Primary offline-first SQLite operational database for Qavah user records.
///
/// New accounts start completely empty — zero mock or demo data is ever seeded
/// into production databases.
@DriftDatabase(
  tables: [
    UserProfiles,
    UserSettingsTable,
    Prayers,
    PrayerExceptions,
    PrayerCompletions,
    FastingPlans,
    FastingDays,
    CalendarEvents,
    ExternalCalendarLinks,
    JournalEntries,
    SavedScriptures,
    Meditations,
    ReadingProgressEntries,
    MoodEntries,
    ScheduledReminders,
    SyncOutboxEntries,
  ],
)
class QavahDatabase extends _$QavahDatabase {
  QavahDatabase(super.e);

  factory QavahDatabase.openDefault() {
    return QavahDatabase(driftDatabase(name: 'qavah_user_db'));
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Explicit incremental schema migrations will be added here whenever
      // `schemaVersion` advances past 1.
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  // ---------------------------------------------------------------------------
  // User Settings Helpers
  // ---------------------------------------------------------------------------

  Future<UserSettingsTableData?> getSettings(String userId) {
    return (select(
      userSettingsTable,
    )..where((tbl) => tbl.userId.equals(userId))).getSingleOrNull();
  }

  Stream<UserSettingsTableData?> watchSettings(String userId) {
    return (select(
      userSettingsTable,
    )..where((tbl) => tbl.userId.equals(userId))).watchSingleOrNull();
  }

  Future<void> upsertSettings(UserSettingsTableCompanion companion) {
    return into(userSettingsTable).insertOnConflictUpdate(companion);
  }

  // ---------------------------------------------------------------------------
  // Sync Outbox Helpers
  // ---------------------------------------------------------------------------

  Future<void> enqueueOutbox(SyncOutboxEntriesCompanion entry) {
    return into(syncOutboxEntries).insertOnConflictUpdate(entry);
  }

  Future<List<SyncOutboxEntry>> getPendingOutbox({
    required String userId,
    required int nowEpochMs,
    int limit = 50,
  }) {
    return (select(syncOutboxEntries)
          ..where(
            (tbl) =>
                tbl.userId.equals(userId) &
                tbl.nextRetryAt.isSmallerOrEqualValue(nowEpochMs),
          )
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.createdAt)])
          ..limit(limit))
        .get();
  }

  Future<void> removeOutboxEntry(String id) {
    return (delete(syncOutboxEntries)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> markOutboxFailure({
    required String id,
    required int nextRetryCount,
    required int nextRetryAtMs,
    required String errorMessage,
  }) {
    return (update(syncOutboxEntries)..where((tbl) => tbl.id.equals(id))).write(
      SyncOutboxEntriesCompanion(
        retryCount: Value(nextRetryCount),
        nextRetryAt: Value(nextRetryAtMs),
        lastError: Value(errorMessage),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Local Account Purge (Used on Delete Local Data / Account Deletion)
  // ---------------------------------------------------------------------------

  Future<void> clearAllLocalData() async {
    await transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });
  }
}
