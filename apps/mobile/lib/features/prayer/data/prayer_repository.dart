import 'package:drift/drift.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:uuid/uuid.dart';

/// Offline-first repository for Prayer sessions, recurrence exceptions,
/// and unlimited daily completion history.
class PrayerRepository {
  PrayerRepository({
    required this.database,
    required this.syncCoordinator,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final SyncCoordinator syncCoordinator;
  final Uuid _uuid;

  Stream<List<Prayer>> watchPrayers(String userId) {
    return (database.select(database.prayers)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.timeOfDayMinutes)]))
        .watch();
  }

  Stream<List<PrayerException>> watchExceptions(String userId) {
    return (database.select(
      database.prayerExceptions,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).watch();
  }

  Stream<List<PrayerCompletion>> watchCompletions(String userId) {
    return (database.select(database.prayerCompletions)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .watch();
  }

  Future<String> savePrayer({
    required String userId,
    String? existingId,
    required String title,
    required String description,
    required int timeOfDayMinutes,
    required String recurrenceRule,
    String? recurrenceEndDateIso,
    int reminderMinutesBefore = 10,
    String soundKey = 'gentle_chime',
    bool reminderEnabled = true,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = existingId ?? _uuid.v4();

    if (existingId == null) {
      await database
          .into(database.prayers)
          .insert(
            PrayersCompanion.insert(
              id: id,
              userId: userId,
              createdAt: now,
              updatedAt: now,
              title: title.trim(),
              description: Value(description.trim()),
              timeOfDayMinutes: timeOfDayMinutes,
              recurrenceRule: Value(recurrenceRule),
              recurrenceEndDateIso: Value(recurrenceEndDateIso),
              reminderMinutesBefore: Value(reminderMinutesBefore),
              soundKey: Value(soundKey),
              reminderEnabled: Value(reminderEnabled),
            ),
          );
    } else {
      await (database.update(
        database.prayers,
      )..where((t) => t.id.equals(id))).write(
        PrayersCompanion(
          title: Value(title.trim()),
          description: Value(description.trim()),
          timeOfDayMinutes: Value(timeOfDayMinutes),
          recurrenceRule: Value(recurrenceRule),
          recurrenceEndDateIso: Value(recurrenceEndDateIso),
          reminderMinutesBefore: Value(reminderMinutesBefore),
          soundKey: Value(soundKey),
          reminderEnabled: Value(reminderEnabled),
          updatedAt: Value(now),
          syncStatus: const Value('pending_upsert'),
        ),
      );
    }

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'prayers',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'title': title.trim(),
        'description': description.trim(),
        'timeOfDayMinutes': timeOfDayMinutes,
        'recurrenceRule': recurrenceRule,
        'recurrenceEndDateIso': recurrenceEndDateIso,
        'reminderMinutesBefore': reminderMinutesBefore,
        'soundKey': soundKey,
        'reminderEnabled': reminderEnabled,
        'updatedAt': now,
      },
      nowEpochMs: now,
    );

    return id;
  }

  /// Soft-deletes a prayer series and safely nullifies any linked journal FK.
  Future<void> deletePrayer({
    required String userId,
    required String prayerId,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await database.transaction(() async {
      await (database.update(
        database.prayers,
      )..where((t) => t.id.equals(prayerId))).write(
        PrayersCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );
      // Clean up dangling references in journal entries without losing notes
      await (database.update(database.journalEntries)
            ..where((t) => t.linkedPrayerId.equals(prayerId)))
          .write(const JournalEntriesCompanion(linkedPrayerId: Value(null)));
    });

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'prayers',
      entityId: prayerId,
      operation: 'delete',
      payload: const {},
      nowEpochMs: now,
    );
  }

  /// Skips or overrides a single occurrence date without altering the series.
  Future<void> saveOccurrenceException({
    required String userId,
    required String prayerId,
    required String dateIso,
    bool isSkipped = false,
    int? overrideTimeMinutes,
    String? overrideTitle,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = '${prayerId}_$dateIso';
    await database
        .into(database.prayerExceptions)
        .insertOnConflictUpdate(
          PrayerExceptionsCompanion(
            id: Value(id),
            userId: Value(userId),
            createdAt: Value(now),
            updatedAt: Value(now),
            prayerId: Value(prayerId),
            dateIso: Value(dateIso),
            isSkipped: Value(isSkipped),
            overrideTimeMinutes: Value(overrideTimeMinutes),
            overrideTitle: Value(overrideTitle),
            deletedAt: const Value(null),
          ),
        );
  }

  /// Toggles daily completion for `(prayerId, dateIso)` using deterministic ID
  /// for set-union synchronization across devices.
  Future<bool> toggleCompletion({
    required String userId,
    required String prayerId,
    required String dateIso,
  }) async {
    final id = '$prayerId::$dateIso';
    final existing = await (database.select(
      database.prayerCompletions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;

    if (existing != null && existing.deletedAt == null) {
      await (database.update(
        database.prayerCompletions,
      )..where((t) => t.id.equals(id))).write(
        PrayerCompletionsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );
      await syncCoordinator.enqueueMutation(
        userId: userId,
        entityType: 'prayer_completions',
        entityId: id,
        operation: 'delete',
        payload: const {},
        nowEpochMs: now,
      );
      return false;
    }

    await database
        .into(database.prayerCompletions)
        .insertOnConflictUpdate(
          PrayerCompletionsCompanion(
            id: Value(id),
            userId: Value(userId),
            createdAt: Value(now),
            updatedAt: Value(now),
            prayerId: Value(prayerId),
            dateIso: Value(dateIso),
            completedAt: Value(now),
            deletedAt: const Value(null),
            syncStatus: const Value('pending_upsert'),
          ),
        );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'prayer_completions',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'prayerId': prayerId,
        'dateIso': dateIso,
        'completedAt': now,
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
    return true;
  }

  static PrayerScheduleSpec toSpec(Prayer row) {
    return PrayerScheduleSpec(
      id: row.id,
      title: row.title,
      timeOfDayMinutes: row.timeOfDayMinutes,
      recurrenceRule: row.recurrenceRule,
      recurrenceEndDateIso: row.recurrenceEndDateIso,
      createdDateIso: PrayerScheduleEngine.formatDateIso(
        DateTime.fromMillisecondsSinceEpoch(row.createdAt).toLocal(),
      ),
    );
  }

  static PrayerExceptionSpec toExceptionSpec(PrayerException row) {
    return PrayerExceptionSpec(
      prayerId: row.prayerId,
      dateIso: row.dateIso,
      isSkipped: row.isSkipped,
      overrideTimeMinutes: row.overrideTimeMinutes,
      overrideTitle: row.overrideTitle,
    );
  }
}
