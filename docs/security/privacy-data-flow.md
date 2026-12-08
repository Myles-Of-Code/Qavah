# Qavah Privacy & Data Flow Specification

This document records where each category of personal spiritual data lives, when it leaves the device, and how users control export, backup, and deletion.

## 1. Data Storage Boundaries

| Data Category | Default Storage | Cloud Sync Behavior | Shared with Other Users? | Exposed to Admin Panel? |
|---|---|---|---|---|
| **Account Identity (`uid`, `email`, `displayName`)** | Firebase Auth + local Drift `user_profiles` | Synced to owner-only `users/{uid}` in Cloud Firestore | Display name / initials only in circles user explicitly joins (Phase 6) | Minimal support metadata (`uid`, `email`, role, account status) |
| **Date of Birth (`dateOfBirthIso`)** | Local Drift `user_profiles` | Optional owner-only field | **Never** | **Never** |
| **Prayers, Recurrence Exceptions & Completions** | Local Drift SQLite (`prayers`, `prayer_exceptions`, `prayer_completions`) | Queued via `SyncCoordinator` outbox to owner-only `users/{uid}/...` when signed in | **Never** | **Never** |
| **Fasting Plans & Daily Check-Ins** | Local Drift SQLite (`fasting_plans`, `fasting_days`) | Queued via `SyncCoordinator` outbox to owner-only `users/{uid}/...` when signed in | **Never** | **Never** |
| **Personal Calendar Events** | Local Drift SQLite (`calendar_events`) | Queued via `SyncCoordinator` outbox to owner-only `users/{uid}/...` when signed in | **Never** | **Never** |
| **Saved Scriptures, Highlights, Verse Notes & Meditations** | Local Drift SQLite (`saved_scriptures`, `meditations`, `reading_progress_entries`) | Queued via `SyncCoordinator` outbox to owner-only `users/{uid}/...` when signed in | Only when user explicitly taps native **Share** | **Never** |
| **Private Journal Reflections** | **Strictly Device-Local** Drift SQLite (`journal_entries`) | **OFF by default.** Never enqueued to `sync_outbox_entries` unless the user explicitly enables **Private journal cloud backup** in Settings (`journalCloudSyncOptIn = true`). | **Never** (except explicit user-initiated per-entry export/share) | **Never** (strictly forbidden by Firestore Rules & Admin design) |
| **KJV Scripture & Strong's Lexicon Reference DB** | Bundled read-only SQLite (`assets/db/qavah_scripture.db.gz`, extracted to app support dir) | Never uploaded; 100% offline | N/A (public domain / CC-BY-SA reference data) | N/A |
| **Mood Check-Ins & Future Opt-In AI Reflections (Phase 6)** | Local Drift SQLite (`mood_entries`) | Owner-only sync; AI encouragement **OFF by default** and gated by explicit opt-in consent (`aiMoodConsentOptIn`). Zero AI-generated Bible verses. | **Never** | **Never** |

## 2. Referential Integrity & Safe Deletion

- **Deleting a Prayer:** Soft-deletes the prayer row (`deletedAt`) and safely sets `journal_entries.linkedPrayerId = null` inside the same SQLite transaction so user reflections are never orphaned or lost.
- **Deleting a Fasting Plan:** Soft-deletes the plan and its child `fasting_days`, and safely sets `journal_entries.linkedFastingPlanId = null` without deleting journal reflections.
- **Narrowing Fasting Dates:** Before applying a date edit that removes days with existing check-ins or notes, `FastingRepository.inspectDateEditImpact` surfaces a mandatory confirmation warning listing affected dates while preserving all surviving dates' check-ins and notes verbatim.

## 3. User-Controlled Portability & Erasure

1. **Export Personal Data (`PersonalDataService.writeExportFile`):** Generates a versioned (`schemaVersion: 1`) pretty-printed JSON archive (`QavahBackupArchive`) containing the user's non-deleted prayers, completions, fasting plans/days, calendar events, journal entries, saved scriptures, meditations, and mood entries, shared through the native Android share sheet (`share_plus`).
2. **Import / Restore Backup (`PersonalDataService.importFromJson`):** Validates archive schema and structure before idempotently upserting (`insertOnConflictUpdate`) records scoped strictly to the signed-in user's ID inside a single SQLite transaction.
3. **Delete Local Device Data:** Available in Settings with confirmation dialog; purges all tables in local `QavahDatabase` (`clearAllLocalData`).
4. **Delete Account:** Available in Settings with confirmation dialog; clears local Drift data, calls `deleteUserAccountData` Cloud Function (with owner-doc fallback on Spark tier), deletes the Firebase Auth account (prompting re-authentication if Firebase enforces `requires-recent-login`), and signs out cleanly.
