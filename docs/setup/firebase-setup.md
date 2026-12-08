# Qavah — Firebase Setup Guide (Windows 11)

This guide explains how to create and configure separate **development (`qavah-dev`)** and **production (`qavah-prod`)** Firebase environments for Qavah without ever committing credentials or private keys to GitHub.

---

## 1. Prerequisites & Tooling

Ensure Node.js (`v20+`) and Flutter are installed (see [`windows-development-setup.md`](windows-development-setup.md)), then install the Firebase CLI globally:

```powershell
npm install -g firebase-tools
firebase --version
```

Sign in to your Google / Firebase account:

```powershell
firebase login
```

---

## 2. Create Separate `qavah-dev` and `qavah-prod` Projects

Never test development changes or automated tests against your production database.

1. Open https://console.firebase.google.com/.
2. Create **two** separate Firebase projects:
   - **Development:** `qavah-dev` (choose a unique project ID such as `qavah-dev-<suffix>` if `qavah-dev` is already taken globally).
   - **Production / Closed Testing:** `qavah-prod` (e.g., `qavah-prod-<suffix>`).
3. Copy `firebase/.firebaserc.example` to `firebase/.firebaserc` locally and replace the placeholder IDs with your actual project IDs:

```powershell
Copy-Item firebase\.firebaserc.example firebase\.firebaserc
```

---

## 3. Billing Plan & Cost Safeguards (Spark vs. Blaze)

| Service | Spark Plan (Free — \$0/mo) | Blaze Plan (Pay-as-you-go) |
|---|---|---|
| Firebase Auth (Email + Google) | Included | Included (free tier preserved) |
| Cloud Firestore | Included (1 GiB, 50K reads / 20K writes / day) | Free tier preserved, billed only above quota |
| Firebase App Check / FCM / Crashlytics | Included | Included |
| Firebase Local Emulator Suite | Included (\$0 local) | Included (\$0 local) |
| Cloud Functions v2 (cloud deploy) | Not available | **Required** (includes 2M free invocations/mo) |
| Firebase Storage (default bucket) | Requires Blaze on new projects | **Required** (includes 5 GB free storage) |

- **Phase 2 Recommendation:** Start `qavah-dev` on the **Spark (Free)** tier for live Authentication and Firestore, while testing Cloud Functions and Security Rules locally at **\$0** using the **Firebase Local Emulator Suite**.
- **Before upgrading to Blaze (Phases 6–9):** In Google Cloud Console → **Billing → Budgets & alerts**, create budget alerts at **\$5, \$10, and \$20/month** so spend is always visible and capped early.

---

## 4. Register the Android App (`com.coretech.qavah`) & SHA-1

1. Extract your local Android debug SHA-1 fingerprint on Windows:

```powershell
keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android | Select-String "SHA1"
```

2. In Firebase Console (`qavah-dev`):
   - Click **Add app → Android**.
   - **Android package name:** `com.coretech.qavah`
   - **App nickname:** `Qavah Android (Dev)`
   - **Debug signing certificate SHA-1:** Paste the SHA-1 from Step 1 (required for **Google Sign-In**).
3. Download **`google-services.json`** and place it locally at:
   `apps/mobile/android/app/google-services.json`
   > **Security Rule:** `google-services.json` is listed in `.gitignore` and must **never** be committed to GitHub.

---

## 5. Enable Core Firebase Services (`qavah-dev`)

### Authentication
1. Go to **Build → Authentication → Get started**.
2. Under **Sign-in method**, enable:
   - **Email/Password**
   - **Google** (select a project support email and save).
3. Note the **Web Client ID** shown under the Google provider's *Web SDK configuration* — pass it via `--dart-define=GOOGLE_OAUTH_CLIENT_ID_WEB=<id>` when running Android Google Sign-In if needed.

### Cloud Firestore
1. Go to **Build → Firestore Database → Create database**.
2. Choose **Standard edition**, select your nearest region (e.g., `us-central1` or `europe-west1`), and start in **Production mode** (default deny).
3. Deploy Qavah's declarative rules from `firebase/`:

```powershell
Push-Location firebase
firebase use dev
firebase deploy --only firestore:rules,firestore:indexes
Pop-Location
```

### App Check
1. Go to **Build → App Check → Apps**.
2. Register the Android app with **Play Integrity** (for release builds).
3. For debug emulator/device testing, run the app in debug mode, copy the generated App Check debug token from Android `logcat`, and register it under **App Check → Apps → Manage debug tokens**.
4. Keep App Check in **monitoring mode** during Phases 2–7; enable **enforcement** in Phase 8 after testing release Play Integrity builds.

### Firebase Storage & Cloud Functions (When Ready on Blaze)
```powershell
Push-Location firebase
firebase use dev
firebase deploy --only storage,functions
Pop-Location
```

---

## 6. Running & Testing Locally with Firebase Emulators (\$0)

Run the automated Firestore & Storage Security Rules suite locally (requires Java and `firebase-tools`):

```powershell
Push-Location firebase
firebase emulators:exec --only firestore,storage --project demo-qavah-rules-test "npm --prefix tests test"
Pop-Location
```

Run the mobile app against local Firebase Emulators:

```powershell
# Terminal 1: Start emulators
Push-Location firebase
firebase emulators:start --project demo-qavah-dev
Pop-Location

# Terminal 2: Launch Flutter app pointed at local emulators
Push-Location apps\mobile
flutter run --dart-define=QAVAH_ENV=dev --dart-define=USE_FIREBASE_EMULATORS=true
Pop-Location
```

---

## 7. Assigning Admin Custom Claims (Never From Client)

Admin roles are stored exclusively in Firebase Auth Custom Claims (`role: "admin"` or `role: "moderator"`), never in client-writable Firestore fields:

```powershell
# Keep the service account JSON outside the repository!
$env:GOOGLE_APPLICATION_CREDENTIALS = "C:\secure-keys\qavah-dev-adminsdk.json"
node scripts/set-admin-claim.mjs <TARGET_USER_UID> admin
```
