# Qavah Administrative Web Panel Architecture (`apps/admin`)

## 1. Overview
`apps/admin` is a standalone Flutter Web administrative console built with the **Qavah — Monochrome Editorial** design language (`#FFFFFF` / `#0A0A0C`, bundled SIL OFL 1.1 `Inter` & `Newsreader` fonts, tabular numerals, hairline surfaces). It shares domain DTOs and validators with the mobile app through `packages/qavah_core` and communicates exclusively with server-verified Cloud Functions (`functions/src/admin_api.ts`).

## 2. Server-Verified RBAC Matrix
Authentication uses Firebase Auth (Email/Password + Google Web Sign-In) followed by a forced ID token refresh (`getIdTokenResult(true)`). Client state is **never trusted** for authorization; every Cloud Function independently asserts `request.auth.token.role` (`assertAdminRole`).

| Capability / Module | Standard User | `moderator` Claim | `admin` Claim |
| --- | --- | --- | --- |
| Sign into Admin Panel | Denied (`/unauthorized` + auto sign-out) | Allowed | Allowed |
| Overview Dashboard (`adminGetDashboardMetrics`) | Denied | Read-Only | Read-Only |
| User Directory (`adminListUsers`) | Denied | Denied | Safe account metadata only |
| Suspend / Restore / Set Role (`adminSetUserStatus`, `adminSetUserRole`) | Denied | Denied | Allowed (mandatory reason + `audit_logs`; self-lockout blocked) |
| Moderation Queue (`adminListReports`, `adminResolveReport`) | Denied | Allowed (mandatory reason + `audit_logs`) | Allowed (mandatory reason + `audit_logs`) |
| Curated Content (`scripture_catalog`, `mood_recommendations`, `fasting_themes`, `announcements`) | Public client read-only | Read-Only | Create / Edit / Delete (mandatory reason + `audit_logs`; KJV text immutable) |
| Immutable Audit Logs (`adminListAuditLogs`) | Denied | Denied | Read-Only (append-only server writes) |

## 3. Strict Privacy & Integrity Invariants
1. **Zero Private Spiritual Data Access:** Firestore Security Rules restrict `users/{uid}/journal_entries`, `mood_entries`, `prayers`, `prayer_completions`, `fasting_plans`, `fasting_days`, `calendar_events`, `saved_scriptures`, `meditations`, and `reading_progress` strictly to `isOwner(uid)` — explicitly denying `admin` and `moderator` claims. `adminListUsers` projects only `{ uid, displayName, email, role, accountStatus, createdAt, lastSignInAt }`.
2. **Anonymous Prayer Request Shielding:** `adminListReports` strips any `authorUid` field; `circles/{circleId}/request_authors/{reqId}` remains server-only (`allow read, write: if false;`).
3. **Immutable KJV 1769 Scripture Text:** `validateCuratedContentInput` rejects forbidden verse-text fields (`verseText`, `scriptureText`, `kjvText`, `bibleText`, `verses`) and validates canonical Bible reference syntax (`Book Chapter:Verse`).
4. **Immutable Server Audit Trail:** Direct client updates to `community_reports`, curated collections, and `audit_logs` are denied in `firebase/firestore.rules`. Every mutating admin callable writes an immutable `audit_logs/{logId}` entry in the same atomic batch or immediately after the Auth Admin SDK mutation.

## 4. Bootstrapping the First Administrator
No admin UID or email is ever hardcoded in source control. Assign the initial custom claim via `functions/scripts/bootstrap_admin.mjs`:

```bash
# Local Firebase Emulator Suite
FIREBASE_AUTH_EMULATOR_HOST=127.0.0.1:9099 GCLOUD_PROJECT=qavah-dev-coretech \
  node functions/scripts/bootstrap_admin.mjs --email admin@example.com --role admin

# Live Firebase project (requires Admin SDK credentials)
GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
  node functions/scripts/bootstrap_admin.mjs --uid <firebase-uid> --role admin
```

## 5. Running & Building `apps/admin`
Web Firebase configuration is injected at compile time via `--dart-define` (zero live keys committed to git):

```bash
# Local development against Firebase Emulator Suite
flutter run -d chrome \
  --dart-define=USE_FIREBASE_EMULATOR=true \
  --dart-define=QAVAH_ENV=dev

# Production Web Release Bundle (Firebase Web App ID: 1:921786766178:web:b805202b5760b8851d923b)
flutter build web --release \
  --dart-define=FIREBASE_API_KEY=<web-api-key> \
  --dart-define=FIREBASE_PROJECT_ID=qavah-dev-coretech \
  --dart-define=QAVAH_ENV=dev
```

> **Spark Free Tier Note:** `Qavah Admin Web Dev` is registered on `qavah-dev-coretech` and updated Firestore Rules & Composite Indexes are deployed live. Cloud Functions v2 (`admin_api.ts`) remain verified locally via unit tests and the Firebase Emulator Suite until explicit Blaze plan upgrade approval.
