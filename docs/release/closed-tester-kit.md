# Qavah — Closed Testing Onboarding & Feedback Kit

Thank you for helping test **Qavah** before public launch! Qavah is a quiet, monochrome Christian spiritual rhythm companion built for offline-first reliability and strict spiritual privacy.

---

## 1. How to Install (Selected Testers)
- **Via Google Play Closed Testing Link:**
  1. Tap the Closed Testing opt-in URL shared with your invited Google email.
  2. Tap **Become a tester**, then tap **Download it on Google Play**.
- **Via Direct Verification APK (Internal Testers Only):**
  1. Transfer `app-release.apk` (`arm64`) to your Android phone.
  2. Tap the file and allow installation from your file manager when prompted.

---

## 2. What to Verify (13-Point Tester Checklist)
Please test these core flows on your Android phone over a few days and note any rough edges:

1. **First Launch & Sign-In:** Sign up or sign in with Email/Password or Google. Confirm a brand-new account starts calm and empty (no fake demo prayers or fake journal entries).
2. **Offline KJV Bible & Strong's:** Turn on **Airplane Mode**. Open **Bible**, switch books/chapters, search for `"shepherd"` or `"wait"`, bookmark a verse, and tap a tagged word to inspect its Strong's Hebrew/Greek entry.
3. **Typography & Themes:** Open **Settings** and toggle Light/Dark monochrome mode, font size, line height, and verse numbers. Confirm instant smooth updates.
4. **Prayer Schedule & Streaks:** Create a daily prayer watch, mark it complete on **Home**, and edit/delete it safely.
5. **Fasting Plan:** Start a multi-day fasting plan (e.g., 3-day Daniel Fast), log a daily check-in note, and try narrowing dates to verify the non-destructive warning.
6. **Notifications & Chimes:** Enable notifications in **Settings → Notifications & Permissions**, preview the 4 chimes (*Gentle Chime*, *Morning Bell*, *Soft Harp*, *Quiet Bowl*), and send a test notification.
7. **Home-Screen Widget:** Long-press your Android home screen → **Widgets** → add **Qavah Prayer Times**. Confirm your 3-watch schedule appears cleanly and clears immediately if you sign out.
8. **Private Journal & Biometric Lock:** Create a private journal entry in **Calendar & Journal**. Confirm **Private journal cloud backup** is **OFF by default** in Settings. Toggle **Biometric journal lock** and confirm the journal relocks when backgrounding Qavah.
9. **Calendar Sync (Optional):** Test enabling Device Calendar or Google Calendar sync in Settings, verify zero duplicate events on re-sync, and test the **Keep vs. Remove** choice when disabling.
10. **Mood & Word:** Open **Mood & Word**, select a mood + dial intensity (1–10), verify the offline KJV passage & Strong's badge load instantly, and log a check-in. Confirm **AI pastoral reflections** is **OFF by default**.
11. **Prayer Circle:** Open **Prayer Circle**, test switching Private/Public tabs and posting with **Anonymous** vs **Use my name** *(note: live server callables require the Firebase Blaze deployment step when enabled)*.
12. **Export / Restore Backup:** In **Settings → Privacy & Data**, tap **Export personal data (JSON)** and verify a valid readable JSON archive exports cleanly.
13. **Legal Reader & Accessibility:** Open **Privacy Policy**, **Terms of Service**, and **Support & Data Deletion** under **Settings → About**, and test with Android's system font size enlarged to 130%.

---

## 3. How to Report Feedback
When reporting an issue, please include:
- **Android device model & Android version** (e.g., Pixel 8, Android 15)
- **Which screen / step** you were on
- **Expected vs. actual behavior** (screenshot welcome — please avoid sharing private journal text)
