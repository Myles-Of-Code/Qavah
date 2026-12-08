import 'package:drift/drift.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:uuid/uuid.dart';

/// Offline-first repository for user-authored Calendar events and personal
/// spiritual activities.
class CalendarRepository {
  CalendarRepository({
    required this.database,
    required this.syncCoordinator,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final SyncCoordinator syncCoordinator;
  final Uuid _uuid;

  Stream<List<CalendarEvent>> watchEvents(String userId) {
    return (database.select(database.calendarEvents)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.asc(t.dateIso),
            (t) => OrderingTerm.asc(t.startMinutes),
          ]))
        .watch();
  }

  Future<String> saveEvent({
    required String userId,
    String? existingId,
    required String title,
    required String category,
    required String dateIso,
    int? startMinutes,
    int? durationMinutes,
    String? recurrenceRule,
    String notes = '',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = existingId ?? _uuid.v4();

    if (existingId == null) {
      await database
          .into(database.calendarEvents)
          .insert(
            CalendarEventsCompanion.insert(
              id: id,
              userId: userId,
              createdAt: now,
              updatedAt: now,
              title: title.trim(),
              category: category,
              dateIso: dateIso,
              startMinutes: Value(startMinutes),
              durationMinutes: Value(durationMinutes),
              recurrenceRule: Value(recurrenceRule),
              notes: Value(notes.trim()),
            ),
          );
    } else {
      await (database.update(
        database.calendarEvents,
      )..where((t) => t.id.equals(id))).write(
        CalendarEventsCompanion(
          title: Value(title.trim()),
          category: Value(category),
          dateIso: Value(dateIso),
          startMinutes: Value(startMinutes),
          durationMinutes: Value(durationMinutes),
          recurrenceRule: Value(recurrenceRule),
          notes: Value(notes.trim()),
          updatedAt: Value(now),
          syncStatus: const Value('pending_upsert'),
        ),
      );
    }

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'calendar_events',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'title': title.trim(),
        'category': category,
        'dateIso': dateIso,
        'startMinutes': startMinutes,
        'durationMinutes': durationMinutes,
        'recurrenceRule': recurrenceRule,
        'notes': notes.trim(),
        'updatedAt': now,
      },
      nowEpochMs: now,
    );

    return id;
  }

  Future<void> deleteEvent({
    required String userId,
    required String eventId,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (database.update(
      database.calendarEvents,
    )..where((t) => t.id.equals(eventId))).write(
      CalendarEventsCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncStatus: const Value('pending_delete'),
      ),
    );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'calendar_events',
      entityId: eventId,
      operation: 'delete',
      payload: const {},
      nowEpochMs: now,
    );
  }
}
