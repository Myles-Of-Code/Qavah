# Qavah Support & Account Data Deletion Guide

> **Status:** Pre-Launch Ready — Replace placeholder contact email/URL with your live support address before Google Play Console submission.

## 1. How to Delete Your Qavah Account (In-App)
You can permanently delete your Qavah account and all associated data directly inside the Android app at any time:

1. Open **Qavah** and sign in to your account.
2. Navigate to **Profile → Settings** (or tap the Settings icon).
3. Scroll to **PRIVACY & DATA**.
4. *(Optional)* Tap **Export personal data (JSON)** first if you would like a personal backup copy.
5. Tap **Delete account** and confirm the warning dialog.

### What Is Deleted Immediately
- All scheduled Android prayer, fasting, and calendar reminder alarms are cancelled.
- The Android Home-Screen Widget snapshot is wiped (`isSignedIn: false`).
- All local SQLite tables (prayers, completions, fasting plans/days, calendar events, private journal entries, saved scriptures, meditations, mood history, and settings) are erased.
- Your Cloud Firestore user profile and private synced subcollections are purged via `deleteUserAccountData`.
- Your Firebase Authentication account is permanently deleted.

> **Security Note:** If you signed in a long time ago, Firebase may ask you to sign in again briefly (`requires-recent-login`) before finalizing account deletion.

## 2. Requesting Account Deletion Outside the App (Google Play Compliance)
If you no longer have access to the Qavah app on your device, submit an account deletion request from the email address linked to your Qavah account to your designated CoreTech Support Email (configured in Play Console Data Safety). Verified requests are processed and permanently erased within 7 days.

## 3. Troubleshooting & Feedback
- **Reminders not firing on time:** Open **Settings → Notifications & Permissions** and verify Android Notification and Exact Alarm permissions are enabled, and disable aggressive OEM battery optimization for Qavah.
- **Google Calendar sync:** Open **Settings → Calendar Sync** to re-authorize or disable sync (you may choose whether to keep or remove events created by Qavah).
