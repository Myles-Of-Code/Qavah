# Qavah Feature Traceability Matrix

Tracks every handover requirement, simulated prototype service, and production capability from specification through verified implementation.

> **Status Legend:** `Planned` · `In Progress` · `Implemented (Unverified)` · `Verified & Done`

## 1. Prototype Mock & Dummy Data Removal

| ID | Requirement | Pri | Target Phase | Architecture | Acceptance Criteria | Tests | Status |
|---|---|---|---|---|---|---|---|
| D-01 | Eliminate auto-seeded demo content on new accounts | P0 | Phase 3 / 4 | Fresh Drift DB starts empty; optional onboarding card seeds zero spiritual records | New account shows calm empty states with zero fake records | Unit + Widget | Verified & Done |
| D-02 | Remove "Reload sample data" from Settings | P0 | Phase 4 | Absent from production `SettingsScreen` | Setting does not appear anywhere in app | Widget | Verified & Done |
| D-03 | Full 66-book KJV Bible dataset | P0 | Phase 4 | Bundled read-only `qavah_scripture.db.gz` (5.04 MB) + FTS5 index | All 66 books / 1,189 chapters / 31,102 verses searchable offline | Unit (`scripture_database_test.dart`) | Verified & Done |
| D-04 | Remove fake NKJV/AMP/ESV/NIV word-swapping | P0 | Phase 4 | KJV-only at launch (`availableTranslations == ['KJV']`); extensible `BibleRepository` interface | No text-transformation logic exists; only verified KJV available | Unit + Widget | Verified & Done |
| D-05 | Real Strong's Concordance dataset & verse mapping | P0 | Phase 4 | Bundled Open Scriptures Strong's (8,674 Hebrew + 5,523 Greek) + FTS5 + anchor verse links | Tapping tagged words opens verified Strong's ID, lemma, transliteration, dictionary definition separated from editorial note | Unit + Widget | Verified & Done |
| D-06 | Curated Scripture of the Day (offline + remote catalog) | P1 | Phase 4 / 7 | Bundled 31-passage verified KJV rotation (`daily_scriptures`) + Phase 7 remote Firestore catalog | Verified KJV passage daily, 100% offline fallback | Unit | Verified & Done (Phase 4 local); Phase 7 admin catalog planned |
| D-07 | Reviewed Fasting theme library | P2 | Phase 4 / 7 | Pure-Dart `FastingPlanEngine.curatedThemes` + Phase 7 admin Firestore catalog | Selecting a theme populates verified KJV references & prayer points safely | Unit + Widget | Verified & Done (Phase 4 local); Phase 7 admin catalog planned |
| D-08 | Real royalty-free reminder audio files + playback | P0 | Phase 5 | 4 original CC0 WAV chimes (`assets/audio/` + `res/raw/`) + `just_audio` preview + Android notification channels | Tapping preview plays audio; Android notification channel bound to selected raw chime | Unit + Device | Verified & Done |
| D-09 | Remove "Sample verses" header notice | P1 | Phase 4 | Clean `BibleScreen` chapter header with verified `KJV` badge | No sample banner in full KJV reader | Widget | Verified & Done |
| D-10 | Real Privacy Policy, Terms & Support links | P0 | Phase 8 / 9 | Legal-review draft hosted via HTTPS + in-app reader | Non-placeholder policy links live before closed testing | Widget + Release | Planned |
| D-11 | Dynamic app version string | P2 | Phase 3 / 4 | `package_info_plus` (`appVersionProvider`) | Displays actual `versionName` + `versionCode` in Settings | Unit + Widget | Verified & Done |

## 2. Real Platform & Backend Capabilities

| ID | Capability | Target Phase | Architecture | Acceptance Criteria | Tests | Status |
|---|---|---|---|---|---|---|
| F-01 | Monorepo, CI, Android emulator foundation | Phase 1 | Flutter mobile + admin + `qavah_core` + GitHub Actions | `dart format`, `flutter analyze`, tests pass; app launches on Android emulator | Unit + Widget + Emulator | Verified & Done |
| F-02 | Firebase Dev/Prod Auth, Firestore, Storage, Functions, App Check | Phase 2 | Separate `qavah-dev-coretech` / `qavah-prod-coretech` projects, Security Rules, Custom Claims | Email/Password + Google Sign-In wired; Firestore rules deployed live; Auth+Rules Emulator E2E green | Rules Emulator + Auth E2E + Mobile APK | Verified & Done |
| F-03 | Monochrome Editorial Design System & Offline Architecture | Phase 3 | Bundled OFL fonts, Light/Dark Theme, `go_router` + `PopScope`, Riverpod, Drift DB + sync outbox | Pixel-faithful tokens, WCAG AA contrast, Drift & conflict tests green | Unit + Widget + DB | Verified & Done |
| F-04 | Home Dashboard, Bible + Saved + Meditation, Prayers, Fasting, Calendar, Journal, Profile, Settings | Phase 4 | Feature repositories coordinating Drift SQLite + `SyncCoordinator` + bundled KJV/Strong's SQLite | All CRUD, recurrence exceptions, fasting overlap & destructive date-edit warnings, FTS5 search, JSON export/import, live typography settings verified | Unit (`qavah_core` 14 + `mobile` 17) | Verified & Done |
| F-05 | Native Android Notifications, Exact Alarms, Boot/DST, Haptics, Biometrics | Phase 5 | `flutter_local_notifications`, `timezone`, `flutter_timezone`, `permission_handler`, `local_auth` (`FlutterFragmentActivity`), `QavahHaptics` | Deterministic alarms, exact/inexact fallback, boot/tz receivers, snooze/complete actions, biometric auto-relock verified in unit/widget & Kotlin compile | Unit + Widget + Kotlin Compile (Live APK/Device pending `C:` disk space) | Implemented (Live Device Test Pending) |
| F-06 | Native Android Home-Screen Widget | Phase 5 | Kotlin + Jetpack Glance (`QavahPrayerWidget`) bridged via `MethodChannel` + `SharedPreferences` + 30-min `WorkManager` | Renders monochrome 3-watch layout, updates on prayer changes, clears snapshot on sign-out, compiles & passes JUnit tests | Kotlin JUnit + Dart Unit (Live Emulator/Device pending `C:` disk space) | Implemented (Live Device Test Pending) |
| F-07 | Android Device Calendar & Google Calendar Sync | Phase 5 / 6 | Phase 5: native Kotlin `CalendarContract` bridge + `ExternalCalendarLinks` deduplication + Keep/Remove disable dialog; Phase 6: Google Calendar OAuth | Zero duplicate events on re-sync; explicit keep-vs-remove policy on disable | Unit + Device | Phase 5 Android Calendar Verified & Done; Phase 6 Google Calendar Planned |
| F-08 | Prayer Circle (Private Groups & Public Communities) | Phase 6 | Firestore + Cloud Functions v2 (invites, server-only anonymous author mapping, streaks, moderation) | Non-members blocked by Rules; anonymous author UID inaccessible to clients; report/block enforced | Rules Emulator + CF + Integration | Planned |
| F-09 | Mood Counter / Mood Word (Hybrid Verified KJV + Opt-In AI) | Phase 6 | 1–10 tactile dial + Layer 1 verified KJV catalog + optional Layer 2 Cloud Function AI reflection | Zero AI-generated Bible text; offline fallback works; explicit AI consent enforced | Unit + CF + Widget | Planned |
| F-10 | Flutter Web Admin Panel | Phase 7 | `apps/admin` protected by Admin Custom Claims + Cloud Functions + Audit Logs | Non-admins denied client & server; private journals/moods never exposed; audit logs immutable | Rules + CF + Web Widget | Planned |
| F-11 | Security Audit, E2E QA, Export/Import & Account Deletion | Phase 8 | Full Rules/CF/E2E test suite, Crashlytics, WCAG & performance verification | All 13 journeys pass; account deletion purges local + cloud + cancels alarms | Full Suite + Physical Device | Planned |
| F-12 | Android Closed Testing Release | Phase 9 | Release keystore, adaptive icon, Android 12+ splash, signed AAB (+ optional signed APK), Play Console closed track | Signed AAB verified on device & ready for selected closed testers | Release Checklist + Device | Planned |
