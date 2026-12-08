# Qavah Security Model (Phase 2 Baseline)

Security and privacy are foundational architectural properties of Qavah rather than post-launch additions.

---

## 1. Core Security Principles

1. **Default Deny Everywhere:** Both [`firebase/firestore.rules`](../../firebase/firestore.rules) and [`firebase/storage.rules`](../../firebase/storage.rules) end with explicit `allow read, write: if false;` fallbacks.
2. **Zero Client Trust:** Client apps never write `role`, `isAdmin`, `accountStatus`, `suspendedAt`, or `audit_logs`. Privilege escalation attempts are rejected at the Firestore Rules layer and verified by automated emulator tests.
3. **Server-Side Authority for Shared/Sensitive Operations:** Prayer Circle membership changes, invitation redemption, anonymous prayer posting, moderation actions, AI encouragement requests, and admin mutations execute exclusively via authenticated Cloud Functions v2.
4. **Private Data Boundaries:**
   - Personal prayers, fasts, calendar events, saved scriptures, **private journal entries**, and **mood histories** live strictly under `users/{uid}/...` with `request.auth.uid == uid` enforcement.
   - Even authenticated administrators (`role == 'admin'`) are **denied direct read access** to `users/{uid}/journal_entries` and `users/{uid}/mood_entries`.
5. **True Anonymity with Abuse Accountability:**
   - Public/circle prayer requests marked anonymous contain `isAnonymous: true`, `displayName: "Anonymous"`, and zero author UID fields.
   - Author identity for abuse moderation is written exclusively by Cloud Functions into `circles/{circleId}/request_authors/{reqId}`, where Firestore Rules enforce `allow read, write: if false;` for all clients.
6. **Secret Hygiene:**
   - `.env.*`, `google-services.json`, `GoogleService-Info.plist`, `firebase_options*.dart`, Android keystores (`*.jks`, `*.keystore`), `key.properties`, and Firebase Admin service accounts (`*adminsdk*.json`) are strictly gitignored.
   - External AI provider keys (Phase 6) will reside exclusively in Google Cloud Secret Manager accessed by Cloud Functions—never in Flutter APK or Web bundles.

---

## 2. Authentication & Session Controls

- **Providers (Android v1):** Email/Password and Google Sign-In (`firebase_auth` + `google_sign_in`).
- **Role-Based Access Control (Admin Panel):** Enforced via Firebase Auth Custom Claims (`request.auth.token.role == 'admin' | 'moderator'`), provisioned only via out-of-band trusted Admin SDK scripts (`scripts/set-admin-claim.mjs`).
- **App Check:** Wired via `firebase_app_check` (`AndroidDebugProvider` in debug, `AndroidPlayIntegrityProvider` in release). Monitored during early development and enforced before closed testing release (Phase 8).
- **Account Deletion:** Coordinated via `deleteUserAccountData` Cloud Function (recursive Firestore + Storage purge) followed by Firebase Auth user deletion (requiring recent sign-in per Firebase security policy).

---

## 3. Automated Security Verification

All security invariants in `firestore.rules` and `storage.rules` are verified continuously by [`firebase/tests/security_rules.test.mjs`](../../firebase/tests/security_rules.test.mjs) against the Firebase Local Emulator Suite:
- Unauthenticated read/write denial.
- Cross-user profile & private journal isolation.
- Anti-privilege-escalation (`role`, `isAdmin`, `accountStatus` blocked on create & update).
- Admin read denial on private `journal_entries` and `mood_entries`.
- Private circle isolation against guessed document IDs.
- Complete client lock-out on `circles/{id}/request_authors/{reqId}`.
- Admin-only read and client-write denial on `audit_logs`.
- Storage owner-only path, MIME-type, and file-size enforcement.
