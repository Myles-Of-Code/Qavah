import 'package:qavah_core/src/sync/sync_models.dart';

/// Deterministic offline-first conflict resolver enforcing Qavah's data safety
/// policies:
/// - Never silently overwrite newer local user work.
/// - Preserve personal journal entries and verse notes via conflict copies.
/// - Merge daily prayer completions and bookmarks via idempotent set-union.
abstract final class ConflictResolver {
  /// Resolves schedule/plan records (`prayers`, `fasting_plans`, `calendar_events`)
  /// using timestamped last-write-wins with soft-delete tombstone preservation.
  static ConflictResolution resolveScheduleRecord({
    required SyncRecordSnapshot local,
    required SyncRecordSnapshot remote,
    required int lastSyncedAtMs,
  }) {
    final localModifiedSinceSync = local.updatedAtMs > lastSyncedAtMs;
    final remoteModifiedSinceSync =
        (remote.serverUpdatedAtMs ?? remote.updatedAtMs) > lastSyncedAtMs;

    if (!localModifiedSinceSync && remoteModifiedSinceSync) {
      return const ConflictResolution(
        outcome: ConflictOutcome.acceptRemote,
        reason: 'Only remote changed since last sync.',
      );
    }

    if (localModifiedSinceSync && !remoteModifiedSinceSync) {
      return const ConflictResolution(
        outcome: ConflictOutcome.keepLocal,
        reason: 'Only local changed since last sync.',
      );
    }

    // Both changed concurrently: compare timestamps; never clobber newer local edits.
    final remoteEffectiveTs = remote.serverUpdatedAtMs ?? remote.updatedAtMs;
    if (local.updatedAtMs >= remoteEffectiveTs) {
      return const ConflictResolution(
        outcome: ConflictOutcome.keepLocal,
        reason: 'Local edit timestamp is newer than or equal to remote.',
      );
    }

    return const ConflictResolution(
      outcome: ConflictOutcome.acceptRemote,
      reason: 'Remote edit timestamp is strictly newer than local.',
    );
  }

  /// Resolves personal reflection records (`journal_entries`, `saved_scriptures`
  /// verse notes, `fasting_days` notes) where silent data loss is unacceptable.
  static ConflictResolution resolvePersonalNoteRecord({
    required SyncRecordSnapshot local,
    required SyncRecordSnapshot remote,
    required int lastSyncedAtMs,
  }) {
    final localModifiedSinceSync = local.updatedAtMs > lastSyncedAtMs;
    final remoteEffectiveTs = remote.serverUpdatedAtMs ?? remote.updatedAtMs;
    final remoteModifiedSinceSync = remoteEffectiveTs > lastSyncedAtMs;

    if (!localModifiedSinceSync && remoteModifiedSinceSync) {
      return const ConflictResolution(
        outcome: ConflictOutcome.acceptRemote,
        reason: 'Local note was unmodified since last sync.',
      );
    }

    if (localModifiedSinceSync && !remoteModifiedSinceSync) {
      return const ConflictResolution(
        outcome: ConflictOutcome.keepLocal,
        reason: 'Remote note was unmodified since last sync.',
      );
    }

    if (local.contentHash != null &&
        remote.contentHash != null &&
        local.contentHash == remote.contentHash &&
        local.isDeleted == remote.isDeleted) {
      return const ConflictResolution(
        outcome: ConflictOutcome.acceptRemote,
        reason: 'Both devices converged on identical content.',
      );
    }

    return const ConflictResolution(
      outcome: ConflictOutcome.keepBothWithConflictCopy,
      reason:
          'Both local and remote notes changed offline; preserving both with a conflict copy.',
      conflictCopyTitleSuffix: ' (Conflict Copy)',
    );
  }

  /// Idempotent set-union merge for keyed records such as `prayer_completions`
  /// (`prayerId::yyyy-MM-dd`) and Bible bookmarks.
  static Set<String> mergeSetUnion({
    required Set<String> localKeys,
    required Set<String> remoteKeys,
    Set<String> tombstonedKeys = const <String>{},
  }) {
    return <String>{...localKeys, ...remoteKeys}.difference(tombstonedKeys);
  }
}
