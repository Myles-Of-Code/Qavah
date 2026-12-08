import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

import '../core/auth/admin_auth_service.dart';
import '../features/audit/audit_logs_screen.dart';
import '../features/auth/admin_login_screen.dart';
import '../features/auth/unauthorized_screen.dart';
import '../features/content/curated_content_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/moderation/moderation_screen.dart';
import '../features/shell/admin_shell.dart';
import '../features/users/users_screen.dart';
import 'admin_providers.dart';

final adminRouterProvider = Provider<GoRouter>((ref) {
  final sessionNotifier = ValueNotifier<AdminSession>(
    ref.read(currentAdminSessionProvider),
  );
  ref.listen<AdminSession>(currentAdminSessionProvider, (_, next) {
    sessionNotifier.value = next;
  });
  ref.onDispose(sessionNotifier.dispose);

  return GoRouter(
    initialLocation: '/dashboard',
    refreshListenable: sessionNotifier,
    redirect: (context, state) {
      final session = sessionNotifier.value;
      final loc = state.matchedLocation;

      if (session.status == AdminAuthStatus.loading) {
        return null;
      }

      if (session.status == AdminAuthStatus.unauthorized) {
        return loc == '/unauthorized' ? null : '/unauthorized';
      }

      if (!session.isAuthorized) {
        return loc == '/login' ? null : '/login';
      }

      if (loc == '/login' || loc == '/unauthorized' || loc == '/') {
        return '/dashboard';
      }

      // Enforce admin-only routes so moderators cannot navigate to Users or Audit Logs.
      if (session.role != AdminRole.admin &&
          (loc.startsWith('/users') || loc.startsWith('/audit-logs'))) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const AdminLoginScreen()),
      GoRoute(
        path: '/unauthorized',
        builder: (_, _) => const UnauthorizedScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            AdminShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (_, _) => const DashboardScreen(),
          ),
          GoRoute(path: '/users', builder: (_, _) => const UsersScreen()),
          GoRoute(
            path: '/moderation',
            builder: (_, _) => const ModerationScreen(),
          ),
          GoRoute(
            path: '/content',
            builder: (_, _) => const CuratedContentScreen(),
          ),
          GoRoute(
            path: '/audit-logs',
            builder: (_, _) => const AuditLogsScreen(),
          ),
        ],
      ),
    ],
  );
});
