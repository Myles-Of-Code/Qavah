# Qavah Phase 6 Architecture — Prayer Circle, Mood & Word, and Google Calendar Sync

## 1. Mood & Word (Hybrid Verified KJV + Opt-In AI Reflection)

### Layer 1 — 100% Offline Verified KJV Core (`packages/qavah_core`)
- `MoodWordCatalog` defines 8 moods (`Anxious`, `Weary`, `Grateful`, `Peaceful`, `Seeking`, `Grieving`, `Hopeful`, `Conflicted`) × 3 intensity bands (`1–3` Gentle, `4–7` Steady, `8–10` Deep) = 24 curated recommendations.
- Every recommendation stores exact canonical `(bookId, chapter, verseStart, verseEnd)` coordinates and a verified Strong's ID (`Hxxxx` / `Gxxxx`).
- **Non-Negotiable Scripture Guardrail:** `MoodRepository` ALWAYS loads verse text verbatim from Qavah's bundled read-only KJV SQLite database (`BibleRepository`). Zero AI-generated Bible text is ever rendered.
- All 24 recommendations and their Strong's IDs are verified automatically against `assets/db/qavah_scripture.db.gz` in `apps/mobile/test/phase6_features_test.dart`.

### Layer 2 — Optional Opt-In Pastoral Reflection (`generateMoodReflection`)
- Controlled by `user_settings.ai_mood_consent_opt_in` (strictly `false` by default, toggleable in Settings).
- Sends ONLY `{ moodKey, intensity, scriptureRef }` — never journal text, user email, or identity.
- Server-side `buildMoodReflectionPayload` caps length to `<= 280` chars and falls back seamlessly to curated Layer-1 pastoral encouragement when offline, unconfigured, or on Spark tier.

---

## 2. Prayer Circle (Private Invite Groups & Public Communities)

### Server-Enforced Security & True Anonymity (`functions/src/prayer_circle.ts`)
- All mutations run through authenticated Cloud Functions v2 callables (`createCircle`, `createCircleInvite`, `redeemCircleInvite`, `joinPublicCircle`, `leaveCircle`, `postPrayerRequest`, `togglePrayedForRequest`, `reportPrayerRequest`); Firestore Rules deny direct client writes to `circles/**` and `circle_invitations/**`.
- **Private Circle Isolation:** Non-members cannot read private circles, member lists, or requests even by guessing document IDs (`firestore.rules` verified via Firebase Emulator Suite).
- **True Anonymity:** When `isAnonymous === true`, `buildPublicRequestDocument` strips `authorUid` and sets `authorDisplayName: 'Anonymous'` on the client-readable `circles/{id}/requests/{reqId}` document. The real `authorUid` is written exclusively to server-only `circles/{id}/request_authors/{reqId}` (`allow read, write: if false;` for all clients, including circle owners and client admins) for Phase 7 abuse moderation.
- **Safety & Rate Limits:** Hourly per-user posting rate limit (10 requests/hr), `Report request` -> `community_reports` queue (auto-hides after 3 reports), and client-side `Block user` (`users/{uid}/blocked_users/{targetUid}`).

### Firebase Spark vs. Blaze Deployment Note
- Updated `firebase/firestore.rules` and `firebase/firestore.indexes.json` are deployed live to `qavah-dev-coretech` (Spark free tier).
- Live deployment of Cloud Functions v2 (`firebase deploy --only functions`) requires upgrading `qavah-dev-coretech` / `qavah-prod-coretech` to Firebase's **Blaze** plan upon explicit owner approval. Until deployed, the mobile client surfaces a clear status message without crashing.

---

## 3. Google Calendar OAuth Sync (`GoogleCalendarService`)

- Uses incremental OAuth scope authorization (`https://www.googleapis.com/auth/calendar.events`) via `GoogleSignIn.instance.authorizationClient.authorizeScopes(...)` strictly when the user opts into **Google Calendar sync** in Settings (never requested at sign-in).
- Uses official Google Calendar REST API v3 (`https://www.googleapis.com/calendar/v3/calendars/primary/events`) with Drift `external_calendar_links` (`provider = 'google'`) deduplication so re-syncs PATCH existing events in place without duplicates.
- Disabling sync prompts explicitly for **Keep existing events** vs **Remove Qavah events**.
- **Google Cloud Console Setup Prerequisite (for live Google Calendar sync):** Enable the **Google Calendar API** on the Firebase project's linked Google Cloud project and include `.../auth/calendar.events` in the OAuth consent screen scopes (with test users added during closed testing).
