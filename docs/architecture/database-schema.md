# Qavah Database Schema (Phase 2 Firestore Baseline)

This document defines Qavah's Cloud Firestore collection structure, document ownership, access rules, and deletion policy. Local Drift (SQLite) tables and offline sync metadata will be appended in **Phase 3**.

---

## 1. User-Owned Collections (`users/{uid}`)

Every personal spiritual record is strictly scoped under `users/{uid}` and accessible only to the authenticated owner (`request.auth.uid == uid`).

| Path | Purpose | Sync / Retention | Deletion Behaviour |
|---|---|---|---|
| `users/{uid}` | Minimal profile metadata (`displayName`, `email`, `dateOfBirth`, `schemaVersion`, `createdAt`, `updatedAt`) | Bidirectional; retained while account active | Purged on account deletion |
| `users/{uid}/private/settings` | Theme, haptics, Bible reading preferences, calendar sync preference, first day of week | Bidirectional | Purged on account deletion |
| `users/{uid}/prayers/{id}` | Prayer sessions, recurrence rules, reminder offset, soft-delete tombstones | Bidirectional | Purged on account deletion |
| `users/{uid}/prayer_completions/{id}` | Daily prayer completion log keyed by `(prayerId, yyyy-MM-dd)` | Bidirectional (set-union) | Purged on account deletion |
| `users/{uid}/fasting_plans/{id}` | Fasting plan definitions, dates, theme, reminder times | Bidirectional | Purged on account deletion |
| `users/{uid}/fasting_days/{id}` | Per-day fasting focus, check-ins, and personal notes | Bidirectional | Purged on account deletion |
| `users/{uid}/calendar_events/{id}` | Personal spiritual schedule events | Bidirectional | Purged on account deletion |
| `users/{uid}/journal_entries/{id}` | Private journal entries (**opt-in cloud sync only**; local-first by default; never readable by admins) | Opt-in Bidirectional | Purged on account deletion |
| `users/{uid}/saved_scriptures/{id}` | Bookmarks, highlights, and personal verse notes | Bidirectional | Purged on account deletion |
| `users/{uid}/meditations/{id}` | Scheduled Scripture meditations | Bidirectional | Purged on account deletion |
| `users/{uid}/reading_progress/{id}` | Bible reading position and reading history | Bidirectional | Purged on account deletion |
| `users/{uid}/mood_entries/{id}` | Private mood selections (1–10 intensity) and linked verified scripture IDs (never readable by admins) | Bidirectional | Purged on account deletion |
| `users/{uid}/blocked_users/{targetUid}` | Users blocked by this account in Prayer Circle | Bidirectional | Purged on account deletion |

---

## 2. Shared & Server-Managed Collections

| Path | Ownership & Read Access | Write Authority | Notes |
|---|---|---|---|
| `circles/{circleId}` | Public circles: signed-in users. Private circles: verified members only (`members/{uid}` exists). | Cloud Functions only | Prevents ID-guessing leaks on private circles |
| `circles/{circleId}/members/{uid}` | Circle members only | Cloud Functions only | Managed via invite redemption / leave calls |
| `circles/{circleId}/requests/{reqId}` | Circle members (private) or signed-in users (public) | Cloud Functions only | Anonymous requests never store `authorUid` |
| `circles/{circleId}/request_authors/{reqId}` | **None (server-only)** | Cloud Functions / Admin SDK only | Abuse-moderation audit mapping only |
| `circle_invitations/{tokenHash}` | **None (server-only)** | Cloud Functions only | Expiring invite tokens |
| `scripture_catalog/{docId}` | Signed-in users | Admin Cloud Functions only | Curated daily schedules; canonical KJV immutable |
| `mood_recommendations/{docId}` | Signed-in users | Admin Cloud Functions only | Curated mood metadata referencing verified KJV IDs |
| `fasting_themes/{docId}` | Signed-in users | Admin Cloud Functions only | Curated fasting themes |
| `announcements/{docId}` | Signed-in users | Admin Cloud Functions only | Public platform notices |
| `community_reports/{reportId}` | Moderators & Admins | Signed-in create (`reporterUid == auth.uid`); Moderator update | Abuse & moderation queue |
| `audit_logs/{logId}` | Admins only (`role == 'admin'`) | Cloud Functions / Admin SDK only | Append-only administrative audit trail |
