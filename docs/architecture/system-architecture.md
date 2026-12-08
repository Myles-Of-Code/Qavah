# Qavah System Architecture (Phase 3 Foundation)

Qavah is structured as an offline-first, strictly layered Flutter + Firebase monorepo.

---

## 1. Architectural Layers (`apps/mobile`)

```text
Presentation (Feature Screens & Monochrome Shared Widgets)
   │  reads/mutates via
   ▼
State & DI (Riverpod 3 Providers & Notifiers) + Routing (go_router + PopScope)
   │  delegates to
   ▼
Repositories (Feature Data Coordinators — zero direct Firebase calls from UI)
   ├── Local Persistence: Drift SQLite (`qavah_user_db`, 16 tables + sync_outbox)
   ├── Bundled Reference DB (Phase 4): Read-only SQLite (KJV, Strong's, Mood Library)
   ├── Sync Engine: `SyncCoordinator` + `ConflictResolver` (`packages/qavah_core`)
   └── Cloud Backend: Firebase Auth, Cloud Firestore, Storage, Cloud Functions v2, App Check
```

### Core Boundaries
1. **UI Isolation:** Feature screens only depend on Riverpod providers and shared design widgets (`lib/core/widgets/`). No UI widget communicates directly with Firestore, Storage, or Cloud Functions.
2. **Design System Single Source of Truth:** `Qavah — Monochrome Editorial` tokens live in `lib/core/theme/` (`QavahColors` `ThemeExtension`, `QavahTypography`, `QavahSpacing`, `QavahRadii`, `QavahMotion`) with locally bundled OFL 1.1 fonts (`Inter`, `Newsreader`, `NotoSerif`, `NotoSerifHebrew`, `DMSerifDisplay`) and automated WCAG AA contrast tests.
3. **Navigation & Deep Links:** `go_router` `StatefulShellRoute.indexedStack` manages the 4 core tabs (`/home`, `/bible`, `/prayer`, `/journal`) with `PopScope` returning Android back presses from non-Home tabs to `/home` first. Auth state changes drive deterministic route redirects.
4. **Shared Pure-Dart Core (`packages/qavah_core`):** Environment parsing, canonical monochrome palette constants, and deterministic offline `ConflictResolver` shared across `apps/mobile` and `apps/admin`.
