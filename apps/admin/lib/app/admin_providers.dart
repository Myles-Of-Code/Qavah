import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/auth/admin_auth_service.dart';
import '../data/admin_repository.dart';

/// Indicates whether Firebase Web initialized cleanly at app startup.
final firebaseReadyProvider = Provider<bool>((ref) => false);

/// Injectable authentication service (overridable in widget tests).
final adminAuthServiceProvider = Provider<AdminAuthService>((ref) {
  final ready = ref.watch(firebaseReadyProvider);
  final service = FirebaseAdminAuthService(firebaseReady: ready);
  ref.onDispose(service.dispose);
  return service;
});

/// Live stream of the current server-verified admin session.
final adminSessionStreamProvider = StreamProvider<AdminSession>((ref) {
  final service = ref.watch(adminAuthServiceProvider);
  return service.watchSession();
});

/// Synchronous convenience selector for the latest known session.
final currentAdminSessionProvider = Provider<AdminSession>((ref) {
  final asyncSession = ref.watch(adminSessionStreamProvider);
  return asyncSession.asData?.value ??
      ref.read(adminAuthServiceProvider).currentSession;
});

/// Injectable repository for all Phase 7 administrative Cloud Function calls.
final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  final ready = ref.watch(firebaseReadyProvider);
  return CloudFunctionsAdminRepository(firebaseReady: ready);
});

class AdminThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.light;

  void toggle() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}

final adminThemeModeProvider =
    NotifierProvider<AdminThemeModeNotifier, ThemeMode>(
      AdminThemeModeNotifier.new,
    );
