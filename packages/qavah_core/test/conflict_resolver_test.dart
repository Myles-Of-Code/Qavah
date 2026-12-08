import 'package:qavah_core/qavah_core.dart';
import 'package:test/test.dart';

void main() {
  group('ConflictResolver.resolveScheduleRecord', () {
    test('accepts remote when only remote changed since last sync', () {
      final resolution = ConflictResolver.resolveScheduleRecord(
        local: const SyncRecordSnapshot(id: 'p1', updatedAtMs: 1000),
        remote: const SyncRecordSnapshot(
          id: 'p1',
          updatedAtMs: 2000,
          serverUpdatedAtMs: 2000,
        ),
        lastSyncedAtMs: 1000,
      );

      expect(resolution.outcome, ConflictOutcome.acceptRemote);
    });

    test('keeps local when local edit is newer than remote', () {
      final resolution = ConflictResolver.resolveScheduleRecord(
        local: const SyncRecordSnapshot(id: 'p1', updatedAtMs: 3000),
        remote: const SyncRecordSnapshot(
          id: 'p1',
          updatedAtMs: 2500,
          serverUpdatedAtMs: 2500,
        ),
        lastSyncedAtMs: 1000,
      );

      expect(resolution.outcome, ConflictOutcome.keepLocal);
    });
  });

  group('ConflictResolver.resolvePersonalNoteRecord', () {
    test(
      'creates a conflict copy when both devices edited offline with differing text',
      () {
        final resolution = ConflictResolver.resolvePersonalNoteRecord(
          local: const SyncRecordSnapshot(
            id: 'j1',
            updatedAtMs: 2000,
            contentHash: 'hash-local',
          ),
          remote: const SyncRecordSnapshot(
            id: 'j1',
            updatedAtMs: 2100,
            serverUpdatedAtMs: 2100,
            contentHash: 'hash-remote',
          ),
          lastSyncedAtMs: 1000,
        );

        expect(resolution.outcome, ConflictOutcome.keepBothWithConflictCopy);
        expect(resolution.conflictCopyTitleSuffix, ' (Conflict Copy)');
      },
    );

    test('accepts remote without conflict copy when content hash matches', () {
      final resolution = ConflictResolver.resolvePersonalNoteRecord(
        local: const SyncRecordSnapshot(
          id: 'j1',
          updatedAtMs: 2000,
          contentHash: 'same-hash',
        ),
        remote: const SyncRecordSnapshot(
          id: 'j1',
          updatedAtMs: 2100,
          serverUpdatedAtMs: 2100,
          contentHash: 'same-hash',
        ),
        lastSyncedAtMs: 1000,
      );

      expect(resolution.outcome, ConflictOutcome.acceptRemote);
    });
  });

  group('ConflictResolver.mergeSetUnion', () {
    test('unions completions across devices while respecting tombstones', () {
      final merged = ConflictResolver.mergeSetUnion(
        localKeys: const {'p1::2026-12-07', 'p2::2026-12-07'},
        remoteKeys: const {'p1::2026-12-07', 'p3::2026-12-07'},
        tombstonedKeys: const {'p2::2026-12-07'},
      );

      expect(merged, {'p1::2026-12-07', 'p3::2026-12-07'});
    });
  });
}
