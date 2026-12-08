import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:uuid/uuid.dart';

/// Offline-first repository for Fasting plans and daily breakdowns, supporting
/// overlapping plans and safe date-range edits with destructive-change checks.
class FastingRepository {
  FastingRepository({
    required this.database,
    required this.syncCoordinator,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final SyncCoordinator syncCoordinator;
  final Uuid _uuid;

  Stream<List<FastingPlan>> watchPlans(String userId) {
    return (database.select(database.fastingPlans)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.startDateIso)]))
        .watch();
  }

  Stream<List<FastingDay>> watchDaysForPlan(String fastingPlanId) {
    return (database.select(database.fastingDays)
          ..where(
            (t) => t.fastingPlanId.equals(fastingPlanId) & t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.dayNumber)]))
        .watch();
  }

  Future<List<FastingDay>> getDaysForPlan(String fastingPlanId) {
    return (database.select(database.fastingDays)
          ..where(
            (t) => t.fastingPlanId.equals(fastingPlanId) & t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.dayNumber)]))
        .get();
  }

  Future<FastingDateEditImpact> inspectDateEditImpact({
    required String fastingPlanId,
    required String newStartDateIso,
    required String newEndDateIso,
  }) async {
    final existing = await getDaysForPlan(fastingPlanId);
    return FastingPlanEngine.analyzeDateRangeEdit(
      newStartDateIso: newStartDateIso,
      newEndDateIso: newEndDateIso,
      existingDays: existing
          .map(
            (d) => (
              dateIso: d.dateIso,
              hasUserData: d.completed || d.personalNote.trim().isNotEmpty,
            ),
          )
          .toList(growable: false),
    );
  }

  Future<String> createPlan({
    required String userId,
    required String title,
    required String fastingType,
    String? themeKey,
    required String startDateIso,
    required String endDateIso,
    List<int> reminderTimesMinutes = const [480, 1080],
    String notes = '',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final planId = _uuid.v4();
    final generatedDays = FastingPlanEngine.generateDays(
      startDateIso: startDateIso,
      endDateIso: endDateIso,
      themeKey: themeKey,
    );

    await database.transaction(() async {
      await database
          .into(database.fastingPlans)
          .insert(
            FastingPlansCompanion.insert(
              id: planId,
              userId: userId,
              createdAt: now,
              updatedAt: now,
              title: title.trim(),
              fastingType: fastingType.trim(),
              themeKey: Value(themeKey),
              startDateIso: startDateIso,
              endDateIso: endDateIso,
              reminderTimesJson: Value(jsonEncode(reminderTimesMinutes)),
              notes: Value(notes.trim()),
            ),
          );

      for (final day in generatedDays) {
        final dayId = '${planId}_${day.dateIso}';
        await database
            .into(database.fastingDays)
            .insert(
              FastingDaysCompanion.insert(
                id: dayId,
                userId: userId,
                createdAt: now,
                updatedAt: now,
                fastingPlanId: planId,
                dateIso: day.dateIso,
                dayNumber: day.dayNumber,
                focusTitle: Value(day.focusTitle),
                scriptureRef: Value(day.scriptureRef),
                prayerPoints: Value(day.prayerPoints),
              ),
            );
      }
    });

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'fasting_plans',
      entityId: planId,
      operation: 'upsert',
      payload: {
        'id': planId,
        'title': title.trim(),
        'fastingType': fastingType.trim(),
        'themeKey': themeKey,
        'startDateIso': startDateIso,
        'endDateIso': endDateIso,
        'reminderTimes': reminderTimesMinutes,
        'notes': notes.trim(),
        'updatedAt': now,
      },
      nowEpochMs: now,
    );

    return planId;
  }

  /// Updates an existing fasting plan while preserving existing notes/check-ins
  /// on dates that remain inside the updated range.
  Future<void> updatePlan({
    required String userId,
    required String planId,
    required String title,
    required String fastingType,
    String? themeKey,
    required String startDateIso,
    required String endDateIso,
    List<int> reminderTimesMinutes = const [480, 1080],
    String notes = '',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final existingDays = await getDaysForPlan(planId);
    final byDate = <String, FastingDay>{
      for (final d in existingDays) d.dateIso: d,
    };

    final generatedDays = FastingPlanEngine.generateDays(
      startDateIso: startDateIso,
      endDateIso: endDateIso,
      themeKey: themeKey,
    );
    final newDates = generatedDays.map((d) => d.dateIso).toSet();

    await database.transaction(() async {
      await (database.update(
        database.fastingPlans,
      )..where((t) => t.id.equals(planId))).write(
        FastingPlansCompanion(
          title: Value(title.trim()),
          fastingType: Value(fastingType.trim()),
          themeKey: Value(themeKey),
          startDateIso: Value(startDateIso),
          endDateIso: Value(endDateIso),
          reminderTimesJson: Value(jsonEncode(reminderTimesMinutes)),
          notes: Value(notes.trim()),
          updatedAt: Value(now),
          syncStatus: const Value('pending_upsert'),
        ),
      );

      // Soft-delete days that fall outside the confirmed new date range
      for (final oldDay in existingDays) {
        if (!newDates.contains(oldDay.dateIso)) {
          await (database.update(
            database.fastingDays,
          )..where((t) => t.id.equals(oldDay.id))).write(
            FastingDaysCompanion(
              deletedAt: Value(now),
              updatedAt: Value(now),
              syncStatus: const Value('pending_delete'),
            ),
          );
        }
      }

      // Upsert days in the new range while preserving existing check-ins & notes
      for (final gen in generatedDays) {
        final preserved = byDate[gen.dateIso];
        final dayId = preserved?.id ?? '${planId}_${gen.dateIso}';
        await database
            .into(database.fastingDays)
            .insertOnConflictUpdate(
              FastingDaysCompanion(
                id: Value(dayId),
                userId: Value(userId),
                createdAt: Value(preserved?.createdAt ?? now),
                updatedAt: Value(now),
                fastingPlanId: Value(planId),
                dateIso: Value(gen.dateIso),
                dayNumber: Value(gen.dayNumber),
                focusTitle: Value(preserved?.focusTitle ?? gen.focusTitle),
                scriptureRef: Value(
                  preserved?.scriptureRef ?? gen.scriptureRef,
                ),
                prayerPoints: Value(
                  preserved?.prayerPoints ?? gen.prayerPoints,
                ),
                personalNote: Value(preserved?.personalNote ?? ''),
                completed: Value(preserved?.completed ?? false),
                deletedAt: const Value(null),
                syncStatus: const Value('pending_upsert'),
              ),
            );
      }
    });

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'fasting_plans',
      entityId: planId,
      operation: 'upsert',
      payload: {
        'id': planId,
        'title': title.trim(),
        'fastingType': fastingType.trim(),
        'themeKey': themeKey,
        'startDateIso': startDateIso,
        'endDateIso': endDateIso,
        'reminderTimes': reminderTimesMinutes,
        'notes': notes.trim(),
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
  }

  Future<void> updateDayCheckIn({
    required String userId,
    required String dayId,
    required bool completed,
    String? personalNote,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (database.update(
      database.fastingDays,
    )..where((t) => t.id.equals(dayId))).write(
      FastingDaysCompanion(
        completed: Value(completed),
        personalNote: personalNote != null
            ? Value(personalNote.trim())
            : const Value.absent(),
        updatedAt: Value(now),
        syncStatus: const Value('pending_upsert'),
      ),
    );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'fasting_days',
      entityId: dayId,
      operation: 'upsert',
      payload: {
        'id': dayId,
        'completed': completed,
        if (personalNote != null) 'personalNote': personalNote.trim(),
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
  }

  Future<void> deletePlan({
    required String userId,
    required String planId,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await database.transaction(() async {
      await (database.update(
        database.fastingPlans,
      )..where((t) => t.id.equals(planId))).write(
        FastingPlansCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );
      await (database.update(
        database.fastingDays,
      )..where((t) => t.fastingPlanId.equals(planId))).write(
        FastingDaysCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );
      // Safely clear dangling journal links without deleting reflections
      await (database.update(
        database.journalEntries,
      )..where((t) => t.linkedFastingPlanId.equals(planId))).write(
        const JournalEntriesCompanion(linkedFastingPlanId: Value(null)),
      );
    });

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'fasting_plans',
      entityId: planId,
      operation: 'delete',
      payload: const {},
      nowEpochMs: now,
    );
  }
}
