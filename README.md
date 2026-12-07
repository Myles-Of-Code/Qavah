# Qavah

**Qavah** is a Christian spiritual rhythm companion built from the ground up with Flutter, Drift (SQLite), Firebase, and native Android integrations (Kotlin + Jetpack Glance).

> **Project Status:** Phase 1 — Development Environment & GitHub Foundation.  
> Feature screens, Firebase backend integration, notifications, and communities are built incrementally across Phases 2–9.

---

## Product Principles

1. Scripture must be accurate, verified, and properly attributed (**KJV** is the approved launch translation).
2. Personal spiritual records (prayers, fasts, journals, mood histories) are private by default.
3. Offline-first local persistence (Drift/SQLite) with safe cloud synchronization (Firestore) and explicit conflict resolution.
4. Calm, strict monochrome visual language (**Qavah — Monochrome Editorial**).
5. Zero fabricated functionality and zero production mock data.

---

## Monorepo Structure

```text
qavah/
├── apps/
│   ├── mobile/                  # Flutter Android-first mobile application (+ Kotlin Glance widget)
│   └── admin/                   # Flutter Web administrative panel (implemented in Phase 7)
├── packages/
│   └── qavah_core/              # Shared pure-Dart models, monochrome tokens, and environment contracts
├── functions/                   # Firebase Cloud Functions v2 (Phase 2+)
├── firebase/                    # Firestore/Storage security rules & indexes (Phase 2+)
├── docs/
│   ├── architecture/            # System architecture, DB schema, synchronization policy
│   ├── setup/                   # Windows 11 setup, Firebase setup, Google Calendar setup
│   ├── security/                # Security model and privacy data flow
│   ├── testing/                 # Testing strategy
│   ├── release/                 # Android release signing & Google Play closed testing
│   ├── decisions/               # Architecture Decision Records (ADRs)
│   └── requirements/            # Feature traceability & content licensing register
├── scripts/                     # Automation & verification scripts
├── .github/workflows/           # GitHub Actions CI checks
├── .env.example                 # Placeholder-only environment template (never commit real secrets)
└── README.md
```

---

## Quick Start (Windows 11)

For complete first-time setup instructions (installing Git, Flutter, Android Studio, SDKs, emulator, and VS Code), see [`docs/setup/windows-development-setup.md`](docs/setup/windows-development-setup.md).

### 1. Clone the repository

```powershell
git clone https://github.com/Myles-Of-Code/Qavah.git
cd Qavah
```

### 2. Install dependencies

```powershell
cd packages\qavah_core; dart pub get
cd ..\..\apps\mobile; flutter pub get
cd ..\admin; flutter pub get
```

### 3. Run code quality & tests

```powershell
# Format check
dart format --output=none --set-exit-if-changed packages\qavah_core apps\mobile apps\admin

# Static analysis & tests
cd packages\qavah_core; dart analyze; dart test
cd ..\..\apps\mobile; flutter analyze; flutter test
cd ..\admin; flutter analyze; flutter test
```

### 4. Run on an Android Emulator

```powershell
# List available emulators
flutter emulators

# Launch an emulator (example)
flutter emulators --launch Medium_Phone_API_37.0

# Run the mobile app
cd apps\mobile
flutter run
```

---

## Documentation Index

- [Windows 11 Development Setup](docs/setup/windows-development-setup.md)
- [Feature Traceability Matrix](docs/requirements/feature-traceability.md)
- [Content Licensing Register](docs/requirements/content-licensing-register.md)
- [Architecture Decision Records](docs/decisions/architecture-decisions.md)
