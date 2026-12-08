import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';

/// Active Firebase bootstrap state, overridden at application startup.
final firebaseBootstrapProvider = Provider<FirebaseBootstrapResult>((ref) {
  return const FirebaseBootstrapResult(
    environment: QavahEnvironment.dev,
    isConfigured: false,
    usingEmulators: false,
    appCheckActivated: false,
  );
});

/// Authentication repository boundary, overridden at startup or in tests.
final authRepositoryProvider = Provider<AuthRepository?>((ref) => null);

/// Live stream of the authenticated Qavah user (`null` when signed out).
final authUserProvider = StreamProvider<QavahAuthUser?>((ref) async* {
  final repo = ref.watch(authRepositoryProvider);
  if (repo == null) {
    yield null;
    return;
  }
  yield repo.currentUser;
  yield* repo.authStateChanges();
});

/// Local Drift SQLite operational database.
final qavahDatabaseProvider = Provider<QavahDatabase>((ref) {
  final db = QavahDatabase.openDefault();
  ref.onDispose(() {
    unawaited(db.close());
  });
  return db;
});

/// Offline-first sync outbox coordinator.
final syncCoordinatorProvider = Provider<SyncCoordinator>((ref) {
  final db = ref.watch(qavahDatabaseProvider);
  final bootstrap = ref.watch(firebaseBootstrapProvider);
  return SyncCoordinator(
    database: db,
    firestore: bootstrap.isConfigured ? FirebaseFirestore.instance : null,
  );
});

/// Dynamic application version string read from native platform metadata.
final appVersionProvider = FutureProvider<String>((ref) async {
  try {
    final info = await PackageInfo.fromPlatform();
    return '${info.version} (${info.buildNumber})';
  } catch (_) {
    return '1.0.0';
  }
});

/// Persisted Light / Dark / System theme mode backed by Drift `user_settings`.
/// Defaults strictly to `ThemeMode.light` per `Qavah — Monochrome Editorial`.
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const String _localSettingsKey = 'local_device';

  @override
  ThemeMode build() {
    unawaited(_loadPersistedTheme());
    return ThemeMode.light;
  }

  Future<void> _loadPersistedTheme() async {
    try {
      final db = ref.read(qavahDatabaseProvider);
      final row = await db.getSettings(_localSettingsKey);
      if (row == null) {
        return;
      }
      final parsed = _parseThemeMode(row.themeMode);
      if (ref.mounted && state != parsed) {
        state = parsed;
      }
    } catch (_) {
      // Keep default light theme if local settings have not been initialized.
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    try {
      final db = ref.read(qavahDatabaseProvider);
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      await db.upsertSettings(
        UserSettingsTableCompanion(
          userId: const Value(_localSettingsKey),
          themeMode: Value(_serializeThemeMode(mode)),
          updatedAt: Value(now),
        ),
      );
    } catch (_) {
      // Theme update remains active in memory even if persistence is unavailable.
    }
  }

  Future<void> toggleLightDark() {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    return setThemeMode(next);
  }

  static ThemeMode _parseThemeMode(String raw) {
    return switch (raw) {
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
  }

  static String _serializeThemeMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
      ThemeMode.light => 'light',
    };
  }
}
