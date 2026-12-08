# Qavah — Windows 11 Development Setup Guide

This step-by-step guide assumes you are setting up **Windows 11** from scratch to build, test, and run **Qavah**. Follow every step in order and verify each command before moving on.

> **Important Note on OneDrive Folders:** On Windows 11, placing active Flutter/Android projects inside a OneDrive-synced folder (such as `OneDrive\Desktop` or `OneDrive\Documents`) can occasionally cause Gradle or `.dart_tool` file-locking errors while OneDrive syncs build outputs. If you encounter file-lock errors during builds, pause OneDrive sync for the project directory or clone the repository to a non-synced folder such as `C:\dev\Qavah`.

---

## 1. Install Git

1. Download the official **Git for Windows** 64-bit installer from https://git-scm.com/download/win.
2. Run the installer and keep the default options (ensure **"Git from the command line and also from 3rd-party software"** is selected).
3. Open a **new** PowerShell window and verify:

```powershell
git --version
```

**Expected output:** `git version 2.x.x.windows.x`

4. Configure your Git commit identity (one-time):

```powershell
git config --global user.name "Your Full Name"
git config --global user.email "you@example.com"
```

---

## 2. Create or Sign In to GitHub

1. Create a free account at https://github.com/signup if you do not already have one.
2. When pushing or pulling for the first time on Windows, **Git Credential Manager** (installed automatically with Git for Windows) will open a browser prompt to sign in securely—no plaintext passwords required.

---

## 3. Install Flutter SDK & Configure PATH

1. Download the latest **Flutter Windows (stable)** zip archive from https://docs.flutter.dev/get-started/install/windows/mobile.
2. Extract the archive to a permanent path **without spaces or restricted permissions**, such as `C:\src\flutter` (so `flutter.bat` is at `C:\src\flutter\bin\flutter.bat`).
3. Add Flutter to your Windows **User PATH**:
   - Press **Win**, type **"Edit environment variables for your account"**, and open it.
   - Under **User variables**, select **Path** → **Edit** → **New**.
   - Add `C:\src\flutter\bin` (or your chosen `flutter\bin` path).
   - Click **OK** on all dialogs.
4. Close and reopen PowerShell, then verify:

```powershell
flutter --version
dart --version
```

**Expected output:** Stable Flutter SDK version (`3.x.x`) and Dart SDK version (`3.x.x`).

---

## 4. Install Android Studio, Android SDK & Command-Line Tools

1. Download **Android Studio** from https://developer.android.com/studio and run the installer.
2. Launch Android Studio and complete the **Android Studio Setup Wizard** (Standard installation). This installs the Android SDK, Platform-Tools (`adb`), and Android Emulator.
3. Install the **Android SDK Command-line Tools** (required by `flutter doctor`):
   - In Android Studio, open **More Actions → SDK Manager** (or **Settings → Languages & Frameworks → Android SDK**).
   - Open the **SDK Tools** tab.
   - Check:
     - **Android SDK Command-line Tools (latest)**
     - **Android SDK Platform-Tools**
     - **Android Emulator**
     - **Android SDK Build-Tools**
   - Click **Apply** and wait for downloads to finish.
4. Accept Android SDK licences from PowerShell:

```powershell
flutter doctor --android-licenses
```

Press `y` and **Enter** to accept each licence prompt.

---

## 5. Create an Android Emulator (AVD)

1. In Android Studio, open **More Actions → Virtual Device Manager** (or **Tools → Device Manager**).
2. Click **Create Virtual Device** (`+`).
3. Choose a phone profile such as **Medium Phone** or **Pixel 8** (preferably with the Play Store icon for testing Google Sign-In and Firebase in later phases).
4. Select the latest stable **Android API system image** (x86_64) and download it if prompted.
5. Click **Finish**.
6. Verify Flutter sees the emulator:

```powershell
flutter emulators
```

---

## 6. Configure a Physical Android Device for USB Debugging

When testing real notifications, haptics, biometrics, or the home-screen widget on a physical Android phone:

1. On your Android device, open **Settings → About phone**.
2. Tap **Build number** seven times until you see *"You are now a developer!"*.
3. Open **Settings → System → Developer options**.
4. Enable **USB debugging**.
5. Connect the phone to your Windows 11 PC via USB data cable and tap **Allow** on the *"Allow USB debugging?"* RSA prompt on your phone.
6. Verify connection:

```powershell
flutter devices
```

Your physical Android device should appear in the output list.

---

## 7. Install VS Code & Recommended Extensions (Optional but Recommended)

1. Download **Visual Studio Code** from https://code.visualstudio.com/ and install it.
2. Open VS Code, go to **Extensions** (`Ctrl+Shift+X`), and install:
   - **Flutter** (`Dart-Code.flutter`) — installs the **Dart** extension automatically.
   - **GitLens** or built-in Source Control for Git inspection.
   - **Error Lens** (optional, surfaces analyzer hints inline).

---

## 8. Verify Your Environment with `flutter doctor`

Run:

```powershell
flutter doctor
```

### What a Successful Installation Looks Like
For Qavah (Android mobile + Flutter Web admin), you should see green checkmarks (`[√]`) for:
- `[√] Flutter`
- `[√] Android toolchain - develop for Android devices`
- `[√] Chrome - develop for the web`
- `[√] Connected device`
- `[√] Network resources`

> Note: `[X] Visual Studio - develop Windows apps` is **expected and harmless** unless you intend to build native Windows desktop binaries. It does **not** affect Android or Flutter Web builds.

### Common `flutter doctor` & Gradle Troubleshooting
- **`cmdline-tools component is missing`:** Open Android Studio → SDK Manager → **SDK Tools** → check **Android SDK Command-line Tools (latest)** → Apply.
- **`Android license status unknown`:** Run `flutter doctor --android-licenses` and accept all prompts.
- **`Unable to locate Android SDK`:** Point Flutter explicitly:
  ```powershell
  flutter config --android-sdk "$env:LOCALAPPDATA\Android\Sdk"
  ```
- **NDK auto-install fails on Android SDK 37 (`Package ndk not found` / `Package 28.2.13676358 not found`):** Android SDK 37 replaced `sdkmanager` with `android.exe sdk install`, which uses `/` instead of `;`. Install the required NDK directly:
  ```powershell
  & "$env:LOCALAPPDATA\Android\sdk\cmdline-tools\latest\bin\android.exe" sdk install "ndk/28.2.13676358"
  ```
- **Gradle fails with `Cannot snapshot ...: not a regular file`:** Windows OneDrive Files On-Demand attaches NTFS cloud reparse point `0x9000a01a` to files under `C:\Users\<you>\OneDrive\`, which Gradle 9.5 rejects even when files are pinned locally. Clone the repository to a non-OneDrive folder such as `C:\dev\Qavah`.
- **Gradle hangs or fails with `No route to host: getsockopt` on `dl.google.com`:** `apps/mobile/android/gradle.properties` includes `-Djava.net.preferIPv4Stack=true` and `-Xmx2G` to prevent Java IPv6 routing timeouts and 8 GB RAM contention on Windows.
- **Emulator fails to boot (disk space or virtualization):** Ensure at least **10–15 GB** of free space on `C:`, enable **Hardware Virtualization (Intel VT-x / AMD-V)** in BIOS/UEFI, and ensure **Windows Hypervisor Platform** is enabled in *Turn Windows features on or off*.

---

## 9. Clone, Install Dependencies & Run Qavah

1. Clone the repository:

```powershell
git clone https://github.com/Myles-Of-Code/Qavah.git
cd Qavah
```

2. Copy the environment placeholder template (for Phase 2+ Firebase configuration; never commit `.env` files):

```powershell
Copy-Item .env.example .env.dev
```

3. Install Dart/Flutter dependencies across the monorepo:

```powershell
Push-Location packages\qavah_core; dart pub get; Pop-Location
Push-Location apps\mobile; flutter pub get; Pop-Location
Push-Location apps\admin; flutter pub get; Pop-Location
```

4. Start an Android emulator and launch the mobile app:

```powershell
flutter emulators --launch Medium_Phone_API_37.0
# Wait for Android home screen to finish booting, then run:
Push-Location apps\mobile
flutter run
Pop-Location
```

5. Run formatting, analysis, and tests:

```powershell
dart format --output=none --set-exit-if-changed packages\qavah_core apps\mobile apps\admin
Push-Location packages\qavah_core; dart analyze; dart test; Pop-Location
Push-Location apps\mobile; flutter analyze; flutter test; Pop-Location
Push-Location apps\admin; flutter analyze; flutter test; Pop-Location
```

6. Inspect runtime logs while running:
   - Press `r` in the `flutter run` terminal for Hot Reload, `R` for Hot Restart, or `q` to quit.
   - Or stream Android device logs directly via `flutter logs`.
