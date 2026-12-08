# Qavah Feature Traceability Matrix

Tracks every handover requirement, simulated prototype service, and production capability from specification through verified implementation.

> **Status Legend:** `Planned` · `In Progress` · `Implemented (Unverified)` · `Verified & Done`

## 1. Prototype Mock & Dummy Data Removal

| ID | Requirement | Pri | Target Phase | Architecture | Acceptance Criteria | Tests | Status |
|---|---|---|---|---|---|---|---|
| D-01 | Eliminate auto-seeded demo content on new accounts | P0 | Phase 3 / 4 | Fresh Drift DB starts empty; optional debug fixture strictly behind `kDebugMode` | New account shows calm empty states with zero fake records | Widget + Integration | Planned |
| D-02 | Remove "Reload sample data" from Settings | P0 | Phase 4 | Absent from production Settings UI | Setting does not appear in release builds | Widget | Planned |
| D-03 | Full 66-book KJV Bible dataset | P0 | Phase 4 | Bundled read-only SQLite DB + FTS5 index | All 66 books / 1,189 chapters / 31,102 verses searchable offline | Unit | Planned |
| D-04 | Remove fake NKJV/AMP/ESV/NIV word-swapping | P0 | Phase 4 | KJV-only at launch; extensible licensed translation interface | No text-transformation logic exists; only verified KJV available | Unit + Widget | Planned |
| D-05 | Real Strong's Concordance dataset & verse mapping | P0 | Phase 4 | Audited licensed lexicon + verse-to-Strong's mapping in reference DB | Tapping tagged words opens verified Strong's ID, script, transliteration, definition | Unit + Widget | Planned |
| D-06 | Curated Scripture of the Day (365-day + remote catalog) | P1 | Phase 4 / 7 | Bundled verified KJV schedule + Firestore `scripture_catalog` | Distinct verified KJV verse daily, 100% offline fallback | Unit | Planned |
| D-07 | Reviewed Fasting theme library | P2 | Phase 4 / 7 | Local seed + admin-curated Firestore `fasting_themes` | Selecting a theme populates verified references & prayer points safely | Unit + Widget | Planned |
| D-08 | Real royalty-free reminder audio files + playback | P0 | Phase 5 | Bundled CC0 chimes + `just_audio` preview + Android notification channels | Tapping preview plays audio; Android notification uses selected sound | Unit + Device | Planned |
| D-09 | Remove "Sample verses" header notice | P1 | Phase 4 | Clean Bible chapter header | No sample banner in full KJV reader | Widget | Planned |
| D-10 | Real Privacy Policy, Terms & Support links | P0 | Phase 8 / 9 | Legal-review draft hosted via HTTPS + in-app reader | Non-placeholder policy links live before closed testing | Widget + Release | Planned |
| D-11 | Dynamic app version string | P2 | Phase 3 / 4 | `package_info_plus` (`appVersionProvider`) | Displays actual `versionName` + `versionCode` in Settings | Unit + Widget | Verified & Done |

## 2. Real Platform & Backend Capabilities

| ID | Capability | Target Phase | Architecture | Acceptance Criteria | Tests | Status |
|---|---|---|---|---|---|---|
| F-01 | Monorepo, CI, Android emulator foundation | Phase 1 | Flutter mobile + admin + `qavah_core` + GitHub Actions | `dart format`, `flutter analyze`, tests pass; app launches on Android emulator | Unit + Widget + Emulator | Verified & Done |
| F-02 | Firebase Dev/Prod Auth, Firestore, Storage, Functions, App Check | Phase 2 | Separate `qavah-dev-coretech` / `qavah-prod-coretech` projects, Security Rules, Custom Claims | Email/Password + Google Sign-In wired; Firestore rules deployed live; Auth+Rules Emulator E2E green | Rules Emulator + Auth E2E + Mobile APK | Verified & Done |
| F-03 | Monochrome Editorial Design System & Offline Architecture | Phase 3 | Bundled OFL fonts, Light/Dark Theme, `go_router` + `PopScope`, Riverpod, Drift DB + sync outbox | Pixel-faithful tokens, WCAG AA contrast, Drift & conflict tests green | Unit + Widget + DB | Verified & Done |
| F-04 | Home Dashboard, Bible + Saved + Meditation, Prayers, Fasting, Calendar, Journal | Phase 4 | Feature repositories coordinating Drift + Firestore sync | All CRUD, recurrence exceptions, fasting overlap/edit warnings, FTS5 search, export work offline & sync | Unit + Widget + Integration | Planned |
| F-05 | Native Android Notifications, Exact Alarms, Boot/DST, Haptics, Biometrics | Phase 5 | `flutter_local_notifications`, `timezone`, `permission_handler`, `local_auth`, Android haptics | Notifications fire reliably, snooze works, deep links open target screens, survives reboot | Unit + Physical Android Device | Planned |
| F-06 | Native Android Home-Screen Widget | Phase 5 | Kotlin + Jetpack Glance bridged to Drift/SharedPreferences + WorkManager | Renders on home screen matching design, updates on prayer completion, handles signed-out state | Kotlin Unit + Physical Device | Planned |
| F-07 | Android Device Calendar & Google Calendar Sync | Phase 5 / 6 | Device Calendar provider + Google OAuth / Calendar REST API + external event link table | Two-way/managed sync without duplicates; explicit policy when disabling sync | Unit + Integration + Device | Planned |
| F-08 | Prayer Circle (Private Groups & Public Communities) | Phase 6 | Firestore + Cloud Functions v2 (invites, server-only anonymous author mapping, streaks, moderation) | Non-members blocked by Rules; anonymous author UID inaccessible to clients; report/block enforced | Rules Emulator + CF + Integration | Planned |
| F-09 | Mood Counter / Mood Word (Hybrid Verified KJV + Opt-In AI) | Phase 6 | 1–10 tactile dial + Layer 1 verified KJV catalog + optional Layer 2 Cloud Function AI reflection | Zero AI-generated Bible text; offline fallback works; explicit AI consent enforced | Unit + CF + Widget | Planned |
| F-10 | Flutter Web Admin Panel | Phase 7 | `apps/admin` protected by Admin Custom Claims + Cloud Functions + Audit Logs | Non-admins denied client & server; private journals/moods never exposed; audit logs immutable | Rules + CF + Web Widget | Planned |
| F-11 | Security Audit, E2E QA, Export/Import & Account Deletion | Phase 8 | Full Rules/CF/E2E test suite, Crashlytics, WCAG & performance verification | All 13 journeys pass; account deletion purges local + cloud + cancels alarms | Full Suite + Physical Device | Planned |
| F-12 | Android Closed Testing Release | Phase 9 | Release keystore, adaptive icon, Android 12+ splash, signed AAB (+ optional signed APK), Play Console closed track | Signed AAB verified on device & ready for selected closed testers | Release Checklist + Device | Planned |
