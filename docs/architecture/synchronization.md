# Qavah Offline Synchronization & Conflict Resolution

Qavah is **offline-first**: all spiritual habits work cleanly with zero network connectivity and synchronize reliably once connectivity returns.

---

## 1. Local Write & Outbox Flow

1. Every user mutation writes immediately to Drift SQLite (`qavah_user_db`) inside a local transaction with `syncStatus = 'pending_upsert'` (or `'pending_delete'` with `deletedAt` tombstone).
2. The repository enqueues a corresponding record in `sync_outbox_entries` via `SyncCoordinator.enqueueMutation`.
3. When authenticated and online, `SyncCoordinator.flushPending` processes queued entries in `createdAt` order, writing to `users/{uid}/{collection}/{entityId}` with `FieldValue.serverTimestamp()`.
4. Failed attempts increment `retryCount` and schedule exponential backoff (`min(3600s, 2^retryCount * 5s)`) without blocking local UI usage.
5. **Private Journal Opt-In Rule:** `journal_entries` are **not** enqueued to `sync_outbox_entries` unless `UserSettingsTable.journalCloudSyncOptIn == true`.

---

## 2. Deterministic Conflict Resolution Policies

Implemented and unit-tested in [`packages/qavah_core/lib/src/sync/conflict_resolver.dart`](../../packages/qavah_core/lib/src/sync/conflict_resolver.dart):

| Entity Group | Policy | Behaviour |
|---|---|---|
| **Prayer Completions, Bible Bookmarks/Highlights** | **Idempotent Set-Union** (`mergeSetUnion`) | Completions keyed by `(prayerId, yyyy-MM-dd)` merge across devices while respecting explicit tombstones. |
| **Prayers, Fasting Plans, Calendar Events** | **Timestamped LWW with Tombstones** (`resolveScheduleRecord`) | If only one side changed since `lastSyncedAt`, accept that change. If both changed concurrently, compare timestamps; **newer local edits are never silently overwritten** by older server snapshots. |
| **Private Journal Entries, Verse Notes, Fasting Day Notes** | **Conflict-Copy Preservation** (`resolvePersonalNoteRecord`) | If both devices modified the same note offline with differing content hashes, Qavah preserves both versions by saving a conflict copy (`"Title (Conflict Copy)"`) rather than silently discarding personal reflections. |
| **Prayer Circles & Community Requests (Phase 6)** | **Server-Authoritative Cloud Functions** | Memberships, invites, `"I prayed"` counts, and group streaks execute transactionally server-side to prevent spoofing and race conditions. |
