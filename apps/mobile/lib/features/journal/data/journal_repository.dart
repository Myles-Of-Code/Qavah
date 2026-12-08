import 'package:drift/drift.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:uuid/uuid.dart';

/// Offline-first Private Journal repository.
///
/// Privacy invariant: Journal entries stay strictly device-local by default
/// and are ONLY enqueued to cloud sync when `journalCloudSyncOptIn` is explicitly
/// enabled by the user.
class JournalRepository {
  JournalRepository({
    required this.database,
    required this.syncCoordinator,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final SyncCoordinator syncCoordinator;
  final Uuid _uuid;

  Stream<List<JournalEntry>> watchEntries(String userId, {String query = ''}) {
    final trimmed = query.trim().toLowerCase();
    return (database.select(database.journalEntries)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch()
        .map((entries) {
          if (trimmed.isEmpty) return entries;
          return entries
              .where(
                (e) =>
                    e.title.toLowerCase().contains(trimmed) ||
                    e.body.toLowerCase().contains(trimmed) ||
                    (e.linkedScriptureRef?.toLowerCase().contains(trimmed) ??
                        false),
              )
              .toList(growable: false);
        });
  }

  Future<String> saveEntry({
    required String userId,
    String? existingId,
    required String title,
    required String body,
    required String entryDateIso,
    String? linkedPrayerId,
    String? linkedFastingPlanId,
    String? linkedScriptureRef,
    required bool cloudSyncOptIn,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = existingId ?? _uuid.v4();

    if (existingId == null) {
      await database
          .into(database.journalEntries)
          .insert(
            JournalEntriesCompanion.insert(
              id: id,
              userId: userId,
              createdAt: now,
              updatedAt: now,
              title: title.trim(),
              body: body.trim(),
              entryDateIso: entryDateIso,
              linkedPrayerId: Value(linkedPrayerId),
              linkedFastingPlanId: Value(linkedFastingPlanId),
              linkedScriptureRef: Value(linkedScriptureRef),
              syncStatus: Value(cloudSyncOptIn ? 'pending_upsert' : 'synced'),
            ),
          );
    } else {
      await (database.update(
        database.journalEntries,
      )..where((t) => t.id.equals(id))).write(
        JournalEntriesCompanion(
          title: Value(title.trim()),
          body: Value(body.trim()),
          entryDateIso: Value(entryDateIso),
          linkedPrayerId: Value(linkedPrayerId),
          linkedFastingPlanId: Value(linkedFastingPlanId),
          linkedScriptureRef: Value(linkedScriptureRef),
          updatedAt: Value(now),
          syncStatus: Value(cloudSyncOptIn ? 'pending_upsert' : 'synced'),
        ),
      );
    }

    if (cloudSyncOptIn) {
      await syncCoordinator.enqueueMutation(
        userId: userId,
        entityType: 'journal_entries',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'title': title.trim(),
          'body': body.trim(),
          'entryDateIso': entryDateIso,
          'linkedPrayerId': linkedPrayerId,
          'linkedFastingPlanId': linkedFastingPlanId,
          'linkedScriptureRef': linkedScriptureRef,
          'updatedAt': now,
        },
        nowEpochMs: now,
      );
    }

    return id;
  }

  Future<void> deleteEntry({
    required String userId,
    required String entryId,
    required bool cloudSyncOptIn,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (database.update(
      database.journalEntries,
    )..where((t) => t.id.equals(entryId))).write(
      JournalEntriesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncStatus: Value(cloudSyncOptIn ? 'pending_delete' : 'synced'),
      ),
    );

    if (cloudSyncOptIn) {
      await syncCoordinator.enqueueMutation(
        userId: userId,
        entityType: 'journal_entries',
        entityId: entryId,
        operation: 'delete',
        payload: const {},
        nowEpochMs: now,
      );
    }
  }

  String formatEntryForExport(JournalEntry entry) {
    final buffer = StringBuffer()
      ..writeln(entry.title)
      ..writeln('Date: ${entry.entryDateIso}')
      ..writeln();
    if (entry.linkedScriptureRef != null &&
        entry.linkedScriptureRef!.isNotEmpty) {
      buffer.writeln('Scripture: ${entry.linkedScriptureRef}');
      buffer.writeln();
    }
    buffer.writeln(entry.body);
    return buffer.toString();
  }
}
