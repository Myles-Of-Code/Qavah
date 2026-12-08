# Google Play Console Closed Testing Submission Guide (Qavah)

> **Release Track Policy:** Upload **ONLY** to a **Closed Testing** track for selected testers. Do **NOT** promote to Production until closed testing feedback, legal counsel sign-off, and explicit founder approval are complete.

---

## 1. Release Identity & Artifacts
- **Application ID / Package Name:** `com.coretech.qavah`
- **App Display Name:** `Qavah`
- **Minimum SDK / Compile SDK:** `minSdk 24` (Android 7.0) / `compileSdk 37`
- **Version:** `1.0.0+1` (`versionName = 1.0.0`, `versionCode = 1`)
- **Signed Release Bundle (Play Console Upload):** `apps/mobile/build/app/outputs/bundle/release/app-release.aab` (**77.86 MB**, R8-shrunk, `jarsigner -verify` passed with `CN=Qavah Release Upload` / `SHA384withRSA`)
- **Optional Direct Sideload APK (`arm64`):** Build anytime via `flutter build apk --release --target-platform android-arm64` -> `apps/mobile/build/app/outputs/flutter-apk/app-release.apk`
- **High-Res Store Icon (512×512 PNG):** `apps/mobile/assets/branding/qavah_play_icon_512.png`

---

## 2. Upload Keystore & Firebase SHA-1 / SHA-256 Setup
Your local PKCS12 Upload Keystore is stored strictly outside Git at:
- `apps/mobile/android/upload-keystore.jks`
- `apps/mobile/android/key.properties`

> **CRITICAL:** Back up `upload-keystore.jks` and `key.properties` immediately to an encrypted password manager / offline backup drive. Never commit either file to Git.

### Register Release Fingerprints in Firebase Console (Required for Google Sign-In)
1. Open **Firebase Console → `qavah-dev-coretech` (and `qavah-prod-coretech` before prod) → Project Settings → Your Apps → Qavah Android**.
2. Click **Add fingerprint** and add the Upload Keystore fingerprints:
   - **Upload Key SHA-1:** `32:29:4D:17:79:48:51:19:FA:6F:31:89:8B:06:E2:38:CE:33:F9:A7`
   - **Upload Key SHA-256:** `10:D1:E8:C9:13:F5:CB:AD:54:08:1A:AC:6F:61:CF:B8:55:E0:1A:0F:7D:92:F4:2C:50:86:EB:AF:05:E1:BC:C6`
3. After your first upload to Google Play Console with **Play App Signing** enabled, also copy Google Play's **App Signing Key** SHA-1 & SHA-256 from **Play Console → Test and release → Setup → App signing** into Firebase Console so Google Sign-In works for Play-installed builds.

---

## 3. Google Play Console Pre-Upload Checklist

### A. Legal & Policy URLs (Publish Legal-Review Drafts First)
Host your counsel-approved versions of these documents on HTTPS:
- `docs/legal/privacy-policy.md` → Play Console **App content → Privacy policy**
- `docs/legal/terms-of-service.md` → Linked from your website & in-app **Settings → About**
- `docs/legal/support-and-data-deletion.md` → Play Console **Data safety → Account deletion URL**

### B. Data Safety Form Exact Answers (Aligned with `privacy-data-flow.md`)
- **Does your app collect or share any required user data types?** Yes (Account info + optional user-created synced content + anonymized crash logs).
- **Is all user data encrypted in transit?** Yes (HTTPS/TLS via Firebase & Google APIs).
- **Do you provide a way for users to request that their data is deleted?** Yes — both in-app (**Settings → Privacy & Data → Delete account**) and via your web deletion contact URL.
- **Data Types Collected (Never Sold / Never Used for Advertising):**
  - *Personal info (Name, Email address, User IDs):* App functionality & Account management.
  - *User-generated content (Prayers, Fasting plans, Saved verses, Optional opt-in Private Journal cloud backup, Optional Prayer Circle posts):* App functionality; Private Journal is device-local by default.
  - *App info & performance (Crash logs via Firebase Crashlytics):* Analytics / stability only; PII and spiritual text scrubbed client-side.
- **Data Shared with Third Parties:** **None** (except user-initiated Google Calendar sync or OS Share).

### C. Special Android Permission Declarations
- **`SCHEDULE_EXACT_ALARM`:** Declare as *Calendar / Reminder / Spiritual Prayer Schedule alarms* (users explicitly configure exact daily prayer watch times). Note Qavah gracefully falls back to inexact alarms if denied.
- **`POST_NOTIFICATIONS`:** Requested strictly just-in-time when the user enables reminders.
- **`READ_CALENDAR` / `WRITE_CALENDAR`:** Requested strictly just-in-time only if the user toggles Android Device Calendar Sync ON in Settings.

---

## 4. Uploading to the Closed Testing Track
1. Open **Google Play Console → Create app → Qavah** (App, Free, declarations accepted).
2. Complete **Store listing** using `apps/mobile/assets/branding/qavah_play_icon_512.png`, monochrome feature graphic, and clean Android screenshots.
3. Go to **Testing → Closed testing → Manage track → Create new release**.
4. Confirm **Google Play App Signing** is enabled.
5. Upload `apps/mobile/build/app/outputs/bundle/release/app-release.aab`.
6. Add concise release notes (see `docs/release/closed-tester-kit.md`), click **Save**, then **Next → Send changes for review**.
7. Under the **Testers** tab, create an email list of selected closed testers (12+ testers for standard personal Play developer accounts), save, and copy the **Join on Android / Join on the web** opt-in link once Google approves the closed track release.
