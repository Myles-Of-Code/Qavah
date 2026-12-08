# Qavah Native Android Capabilities Architecture (Phase 5)

This document details how Qavah integrates with native Android APIs on SDK 24–37 while upholding zero-mock honesty, minimal permissions, and strict privacy boundaries.

## 1. Local Notifications, Exact Alarms & Reboot Resilience

- **Packages:** `flutter_local_notifications` (`23.0.4`), `timezone` (`0.11.2`), `flutter_timezone` (`5.1.1`) + Android core library desugaring (`desugar_jdk_libs:2.1.4`).
- **Deterministic IDs & Channels:** Every scheduled prayer, fasting check-in, and meditation reminder receives a stable FNV-1a 31-bit integer ID (`QavahNotificationService.deterministicId`). Dedicated Android notification channels (`qavah_<category>_<soundKey>`) bind directly to bundled raw WAV chimes (`res/raw/*.wav`) or silent delivery.
- **Exact vs Inexact Fallback:** Uses `AndroidScheduleMode.exactAllowWhileIdle` when `SCHEDULE_EXACT_ALARM` is permitted; gracefully degrades to `inexactAllowWhileIdle` when denied and displays a one-tap **Allow exact** action routing to `Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM`.
- **Reboot, Update & Timezone Resilience:** `AndroidManifest.xml` registers `ScheduledNotificationReceiver`, `ScheduledNotificationBootReceiver` (`BOOT_COMPLETED`, `MY_PACKAGE_REPLACED`, `TIMEZONE_CHANGED`, `TIME_SET`), and `ActionBroadcastReceiver`.
- **Quick Actions & Deep Links:** Prayer notifications include **Complete** (marks today's prayer complete in Drift + refreshes Glance widget) and **Snooze 10m** actions; tapping any notification routes directly to `/prayer`, `/bible`, or `/notifications`.

## 2. Original Bundled Reminder Chime Audio (CC0 1.0)

- Generated deterministically by `scripts/generate_chimes.mjs` (44.1 kHz, 16-bit PCM mono) and dedicated under CC0 1.0 (`apps/mobile/assets/audio/LICENSE-qavah-chimes-CC0.txt`):
  - `gentle_chime.wav`
  - `morning_bell.wav`
  - `soft_harp.wav`
  - `quiet_bowl.wav`
- Stored in both `apps/mobile/assets/audio/` (live in-app preview via `just_audio`) and `apps/mobile/android/app/src/main/res/raw/` (native OS notification playback when closed).

## 3. Just-In-Time Android Permissions & Haptics

- **Zero Upfront Prompts:** Fresh installs request zero OS permissions during onboarding or startup.
- **Just-In-Time Rationale Sheets:** `QavahPermissionService.showRationaleSheet` explains why access is needed before invoking `POST_NOTIFICATIONS` or `READ_CALENDAR`/`WRITE_CALENDAR`, and offers a direct **Open Android Settings** path if permanently denied.
- **Purposeful Haptics:** `QavahHaptics` respects `user_settings.haptics_enabled` (default ON, toggleable in Settings) for restrained confirmations on prayer completions, saves, and chime selection.

## 4. Biometric Lock for Private Journal

- `MainActivity` extends `FlutterFragmentActivity` to host Android `BiometricPrompt` (`local_auth 3.0.2`).
- Enabling **Lock Private Journal with biometrics** in Settings verifies hardware/PIN support and prompts confirmation before enabling.
- When enabled, `CalendarJournalScreen` hides all reflections and search controls behind a monochrome unlock card (`journal_biometric_locked_card`), and `QavahApp`'s `WidgetsBindingObserver` automatically re-locks whenever the app enters `AppLifecycleState.paused` or `hidden`.

## 5. Native Kotlin + Jetpack Glance Home-Screen Widget

- **Implementation:** `QavahPrayerWidget.kt` + `QavahPrayerWidgetReceiver.kt` + `QavahWidgetWorker.kt` + `WidgetSnapshotParser.kt` (`androidx.glance:glance-appwidget:1.1.1`, `androidx.work:work-runtime-ktx:2.10.0`).
- **Visual Design:** Matches `prayer_times_widget/code.html` in monochrome Light (`#FFFFFF`/`#0A0A0C`) and Dark (`#141416`/`#FFFFFF`) via `ColorProvider`, showing Qavah's vector mark (`ic_qavah_widget_mark.xml`), next prayer title/time/countdown, and a 3-watch daily status strip.
- **Privacy on Sign-Out:** Signing out immediately invokes `clearSnapshot()` over `com.coretech.qavah/widget`, erasing all prayer titles from `qavah_widget_prefs` and displaying a neutral `"Sign in to view prayers"` state.
- **Refresh Triggers:** Refreshes on every Drift prayer/completion change, via 30-minute `WorkManager` periodic updates, and on `BOOT_COMPLETED` / `TIMEZONE_CHANGED` / `ACTION_TIME_CHANGED`. Tapping opens `qavah://prayer`.

## 6. Android Device Calendar Sync (`CalendarContract`)

- Implemented via native Kotlin `DeviceCalendarBridge.kt` over `MethodChannel('com.coretech.qavah/device_calendar')` and coordinated by `DeviceCalendarService`.
- **Deduplication:** Persists `(qavahEventId, externalCalendarId, externalEventId)` mappings in Drift's `external_calendar_links` table so re-syncs update existing Android Calendar rows in place without duplicates.
- **Disable Policy:** Disabling Android Device Calendar sync prompts the user explicitly to choose **Keep existing events** or **Remove Qavah events**.
