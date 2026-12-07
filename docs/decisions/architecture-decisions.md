# Architecture Decision Records (ADRs)

This log captures foundational architectural and product decisions made for Qavah.

---

## ADR-001 — Monorepo with Shared `packages/qavah_core`
- **Status:** Accepted (Phase 0 / Phase 1)
- **Context:** Qavah consists of an Android-first Flutter mobile app (`apps/mobile`), a Flutter Web admin panel (`apps/admin`), and a Firebase backend (`firebase/`, `functions/`).
- **Decision:** Use a single Git monorepo containing `apps/mobile`, `apps/admin`, `packages/qavah_core`, `functions`, `firebase`, `docs`, and `scripts`. Place pure-Dart shared contracts, monochrome palette constants, environment parsers, and domain validators in `packages/qavah_core`.
- **Consequences:** Prevents schema drift and colour-token duplication between mobile and admin without coupling backend-only or platform-specific plugins into shared code.

## ADR-002 — Offline-First Persistence with Drift (SQLite) + Firestore Sync
- **Status:** Accepted (Phase 0)
- **Context:** Spiritual habits (prayers, Bible reading, fasting, journaling) must remain dependable offline while synchronizing cleanly across devices when online.
- **Decision:** Use a dual-database local model: a bundled read-only SQLite database (`qavah_scripture.db`) for canonical KJV text, Strong's lexicon, and Layer 1 mood mappings, paired with a Drift user database (`qavah_user.db`) plus an ordered sync outbox and per-entity conflict resolution (set-union for completions/bookmarks, field-LWW for schedules, conflict-copy preservation for private journals and verse notes).
- **Consequences:** Zero network dependency for Scripture reading and daily check-ins, minimal Firestore read costs, and zero silent data loss on personal journals.

## ADR-003 — Verified KJV-Only Launch & Scripture Integrity Guardrail
- **Status:** Accepted (Phase 0)
- **Context:** The prototype simulated NKJV, AMP, ESV, and NIV via word replacement on KJV text.
- **Decision:** Launch exclusively with verified **KJV** text. Never simulate or bundle unlicensed Bible translations. In the Hybrid Mood Word engine, AI may never generate, alter, or invent Bible quotations—every displayed verse is retrieved verbatim from the local verified KJV repository using structured scripture IDs.
- **Consequences:** Preserves theological accuracy, legal compliance, and user trust.

## ADR-004 — Private Journal Local-First Default with Opt-In Cloud Sync
- **Status:** Accepted (Phase 0)
- **Context:** Journal entries contain deeply personal reflections and are labelled Private.
- **Decision:** Store journal entries locally in Drift SQLite protected by optional biometric/device-PIN lock (`local_auth`), with cloud backup to `users/{uid}/journal_entries` explicitly opt-in and clearly disclosed in Privacy & Settings. Administrators have zero access to private journal or mood records.
- **Consequences:** Maximizes user privacy and control while supporting optional multi-device backup for users who choose it.

## ADR-005 — Android-First Authentication & Localization Staging
- **Status:** Accepted (Phase 0)
- **Context:** Android closed testing is the first release milestone. The UX HTML includes a "Continue with Apple" button and 13 language chips.
- **Decision:**
  1. Launch Android with **Email/Password** and **Google Sign-In** (deferring Apple Sign-In to future iOS builds).
  2. Build full Flutter `l10n`/ARB localization infrastructure with **English active for Closed Testing v1**, surfacing additional languages only as verified translations are added so zero decorative/non-functional controls exist.
  3. Add a monochrome Mood & Word entry point on Home and integrate the tactile 1–10 intensity dial + history into `Mood & Word`.
  4. Replace the external Home hero image URL from the HTML mockup with a bundled offline monochrome asset/surface.
- **Consequences:** Eliminates dead UI controls, removes external unverified image dependencies, and keeps Closed Testing v1 focused and dependable.
