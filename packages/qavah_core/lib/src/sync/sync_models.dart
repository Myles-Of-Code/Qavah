/// Local synchronization state tracked on every offline-first user record.
enum SyncStatus {
  synced('synced'),
  pendingUpsert('pending_upsert'),
  pendingDelete('pending_delete'),
  conflict('conflict');

  const SyncStatus(this.dbValue);

  final String dbValue;

  static SyncStatus fromDbValue(String value) {
    return switch (value) {
      'synced' => SyncStatus.synced,
      'pending_upsert' => SyncStatus.pendingUpsert,
      'pending_delete' => SyncStatus.pendingDelete,
      'conflict' => SyncStatus.conflict,
      _ => SyncStatus.pendingUpsert,
    };
  }
}

/// Resolution outcome produced by [ConflictResolver].
enum ConflictOutcome { keepLocal, acceptRemote, keepBothWithConflictCopy }

/// Metadata snapshot used to compare local and remote versions of a record.
class SyncRecordSnapshot {
  const SyncRecordSnapshot({
    required this.id,
    required this.updatedAtMs,
    this.serverUpdatedAtMs,
    this.deletedAtMs,
    this.contentHash,
  });

  final String id;
  final int updatedAtMs;
  final int? serverUpdatedAtMs;
  final int? deletedAtMs;
  final String? contentHash;

  bool get isDeleted => deletedAtMs != null;
}

/// Result of resolving a local-vs-remote conflict.
class ConflictResolution {
  const ConflictResolution({
    required this.outcome,
    required this.reason,
    this.conflictCopyTitleSuffix,
  });

  final ConflictOutcome outcome;
  final String reason;
  final String? conflictCopyTitleSuffix;
}
