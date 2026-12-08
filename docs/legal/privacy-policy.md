# Qavah Privacy Policy (Legal-Review Draft)

> **Status:** Legal-Review Draft — Review with counsel and publish to your verified HTTPS domain before opening Google Play Closed Testing or Public Production.
> **Last Updated:** December 2026
> **Controller / Operator:** CoreTech ("we", "us", "Qavah")

## 1. Our Commitment to Spiritual Privacy
Qavah is designed as a quiet, private Christian spiritual rhythm companion. Your personal reflections, prayers, fasting notes, and mood check-ins belong strictly to you. We never sell personal data, never serve third-party advertising, and never allow Qavah administrators or moderators to read your private spiritual records.

## 2. Information We Process & Where It Lives

### A. Account Identity
- **Collected:** Firebase Auth user ID (`uid`), email address, display name, and optional profile photo URL (when signing in with Email/Password or Google Sign-In).
- **Purpose:** Account authentication, syncing your non-journal settings across your devices, and account deletion support.

### B. Private Journal Reflections (Device-Local by Default)
- **Default Behavior:** Stored **exclusively on your device** in encrypted-at-rest Android app-private SQLite storage.
- **Opt-In Cloud Backup:** Off by default. Only synced to your owner-isolated Cloud Firestore path (`users/{uid}/journal_entries`) if you explicitly turn on **Private journal cloud backup** in **Settings → Privacy & Data**.
- **Admin Access:** Strictly **zero**. Firestore Security Rules block even administrator accounts from reading your journal entries.

### C. Prayers, Fasting Plans, Saved Scriptures, Meditations & Calendar Events
- Stored locally on your device for 100% offline use and synced to your owner-only Cloud Firestore space (`users/{uid}/...`) when signed in.
- Never shared with other users unless you explicitly tap native Android **Share** or enable calendar integration.

### D. Mood & Word Check-Ins and Optional AI Pastoral Reflections
- Mood check-ins (mood key and 1–10 intensity) are stored locally in Drift SQLite and synced only to your owner-only Firestore space.
- **KJV 1769 Scripture pairings** are resolved 100% offline from the bundled SQLite database — **no AI ever generates or modifies Bible verses**.
- **Opt-In AI Reflections:** Off by default (`Settings → Privacy & Data → AI pastoral reflections`). If enabled, Qavah sends only the non-identifying tuple `{ moodKey, intensity, scriptureRef }` — never your journal text, email, or name.

### E. Prayer Circle (Optional Community Feature)
- **Private Circles:** Invite-only via hashed expiring codes. Visible only to verified circle members.
- **Public Communities:** Visible to authenticated Qavah users.
- **True Anonymity:** When you post anonymously, our Cloud Function strips your `authorUid` and display name from the public request document completely. A server-only mapping (`request_authors`) is retained strictly for abuse prevention and is unreadable by all clients and moderators.

### F. Optional Device Permissions & Integrations (Just-In-Time Only)
- **Notifications & Exact Alarms:** Requested only when you configure reminders.
- **Biometric / Device Credential Lock:** Uses Android's native BiometricPrompt solely on-device to guard Private Journal access.
- **Android Device Calendar / Google Calendar Sync:** Off by default. Uses incremental OAuth scope (`https://www.googleapis.com/auth/calendar.events`) only when you explicitly enable sync, and lets you choose **Keep** or **Remove** Qavah-created events when disabling.

### G. Crash Diagnostics (Firebase Crashlytics)
- Release builds collect anonymized crash stack traces via Firebase Crashlytics to maintain app stability.
- Before any diagnostic payload is transmitted, Qavah's client-side scrubber strips email addresses, auth tokens, UIDs, and private spiritual text fields.

## 3. Your Data Rights: Export, Portability & Deletion
1. **Export Anytime:** Use **Settings → Privacy & Data → Export personal data (JSON)** to download a complete, human-readable backup archive.
2. **Delete Local Data:** Use **Settings → Privacy & Data → Delete local device data** to erase on-device records, cancel scheduled local alarms, and wipe the Home-Screen Widget snapshot.
3. **Permanent Account Deletion:** Use **Settings → Privacy & Data → Delete account** to cancel all local alarms, wipe the widget snapshot, erase local Drift SQLite data, purge your Cloud Firestore user data via `deleteUserAccountData`, and permanently delete your Firebase Auth account.

## 4. Children's Privacy
Qavah is not directed to children under 13 (or the minimum digital consent age in your jurisdiction). If we learn an underage account was created without required consent, we will promptly delete it upon request.

## 5. Contact
For privacy inquiries or web-based account deletion assistance, see **Support & Data Deletion** or contact your designated CoreTech Privacy Contact email configured prior to launch.
