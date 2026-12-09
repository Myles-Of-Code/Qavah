import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_editor_sheet_frame.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/presentation/phase2_auth_gate.dart';
import 'package:qavah_mobile/features/bible/presentation/bible_screen.dart';
import 'package:qavah_mobile/features/calendar/presentation/calendar_journal_screen.dart';
import 'package:qavah_mobile/features/home/presentation/home_screen.dart';
import 'package:qavah_mobile/features/mood/presentation/mood_word_screen.dart';
import 'package:qavah_mobile/features/notifications/presentation/notifications_screen.dart';
import 'package:qavah_mobile/features/prayer/presentation/prayer_fasting_screen.dart';
import 'package:qavah_mobile/features/prayer_circle/presentation/prayer_circle_screen.dart';
import 'package:qavah_mobile/features/profile/presentation/profile_screen.dart';
import 'package:qavah_mobile/features/settings/presentation/settings_screen.dart';

/// Application route paths used across navigation and notification deep links.
abstract final class QavahRoutes {
  static const String login = '/auth/login';
  static const String home = '/home';
  static const String bible = '/bible';
  static const String prayer = '/prayer';
  static const String journal = '/journal';
  static const String prayerCircle = '/prayer/circle';
  static const String mood = '/mood';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String settings = '/settings';
}

/// Bridges [AuthRepository.authStateChanges] into a `ChangeNotifier` so
/// `go_router` redirects automatically whenever sign-in or sign-out occurs.
class _AuthRouterRefresh extends ChangeNotifier {
  _AuthRouterRefresh(AuthRepository? repo) {
    if (repo != null) {
      _subscription = repo.authStateChanges().listen((_) => notifyListeners());
    }
  }

  StreamSubscription<Object?>? _subscription;

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}

final qavahRouterProvider = Provider<GoRouter>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapProvider);
  final authRepo = ref.watch(authRepositoryProvider);
  final refreshListenable = _AuthRouterRefresh(authRepo);
  ref.onDispose(refreshListenable.dispose);

  final router = GoRouter(
    initialLocation: QavahRoutes.home,
    refreshListenable: refreshListenable,
    onException: (context, state, router) {
      final raw = state.uri.toString().toLowerCase();
      if (raw.contains('prayer')) {
        router.go(QavahRoutes.prayer);
      } else if (raw.contains('bible')) {
        router.go(QavahRoutes.bible);
      } else if (raw.contains('journal')) {
        router.go(QavahRoutes.journal);
      } else if (raw.contains('notifications')) {
        router.go(QavahRoutes.notifications);
      } else {
        router.go(QavahRoutes.home);
      }
    },
    redirect: (context, state) {
      final isLoggingIn = state.matchedLocation == QavahRoutes.login;
      final isAuthenticated =
          bootstrap.isConfigured && authRepo?.currentUser != null;

      if (!isAuthenticated) {
        return isLoggingIn ? null : QavahRoutes.login;
      }

      if (isLoggingIn) {
        return QavahRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: QavahRoutes.login,
        builder: (context, state) => Consumer(
          builder: (context, ref, _) {
            final mode = ref.watch(themeModeProvider);
            final isDark =
                mode == ThemeMode.dark ||
                (mode == ThemeMode.system &&
                    MediaQuery.platformBrightnessOf(context) ==
                        Brightness.dark);
            return Phase2AuthGate(
              bootstrapResult: bootstrap,
              authRepository: authRepo,
              isDarkMode: isDark,
              onToggleTheme: () =>
                  ref.read(themeModeProvider.notifier).toggleLightDark(),
            );
          },
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _QavahRootShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: QavahRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: QavahRoutes.bible,
                builder: (context, state) => const BibleScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: QavahRoutes.prayer,
                builder: (context, state) => const PrayerFastingScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: QavahRoutes.journal,
                builder: (context, state) => const CalendarJournalScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: QavahRoutes.prayerCircle,
        builder: (context, state) => const PrayerCircleScreen(),
      ),
      GoRoute(
        path: QavahRoutes.mood,
        builder: (context, state) => const MoodWordScreen(),
      ),
      GoRoute(
        path: QavahRoutes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: QavahRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: QavahRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});

class _QavahRootShell extends ConsumerWidget {
  const _QavahRootShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final hideBottomNav = ref.watch(bottomNavHiddenProvider);
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    // Handle Android back button on non-Home tabs: navigate to Home first
    // before exiting the app (handover gap F-09).
    return PopScope(
      canPop: navigationShell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && navigationShell.currentIndex != 0) {
          navigationShell.goBranch(0);
        }
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  QavahShellHeader(
                    isDarkMode: isDark,
                    onToggleTheme: () =>
                        ref.read(themeModeProvider.notifier).toggleLightDark(),
                    onOpenNotifications: () =>
                        context.push(QavahRoutes.notifications),
                    onOpenProfile: () => context.push(QavahRoutes.profile),
                    onOpenSettings: () => context.push(QavahRoutes.settings),
                  ),
                  Expanded(child: navigationShell),
                ],
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: IgnorePointer(
                  ignoring: hideBottomNav,
                  child: AnimatedSlide(
                    offset: hideBottomNav ? const Offset(0, 1.5) : Offset.zero,
                    duration: QavahMotion.surfaceEnter,
                    curve: QavahMotion.surfaceEnterCurve,
                    child: AnimatedOpacity(
                      opacity: hideBottomNav ? 0.0 : 1.0,
                      duration: QavahMotion.surfaceExit,
                      child: QavahFloatingBottomNav(
                        currentIndex: navigationShell.currentIndex,
                        onSelectTab: (index) {
                          navigationShell.goBranch(
                            index,
                            initialLocation:
                                index == navigationShell.currentIndex,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
