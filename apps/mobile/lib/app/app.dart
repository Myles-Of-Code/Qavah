import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/core/native/notification_service.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/features/onboarding/presentation/qavah_intro_flow.dart';

/// Root Qavah application widget using Riverpod, `go_router`, native Android
/// notification/widget/deep-link hooks, biometric background re-locking, and
/// the "Qavah — Monochrome Editorial" light/dark theme system.
class QavahApp extends ConsumerStatefulWidget {
  const QavahApp({super.key});

  @override
  ConsumerState<QavahApp> createState() => _QavahAppState();
}

class _QavahAppState extends ConsumerState<QavahApp>
    with WidgetsBindingObserver {
  static const _systemChannel = MethodChannel('com.coretech.qavah/system');

  StreamSubscription<NotificationTapAction>? _notifSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_initNativeBridges());
  }

  Future<void> _initNativeBridges() async {
    final notifService = ref.read(notificationServiceProvider);
    await notifService.initialize();

    _notifSub = notifService.onNotificationAction.listen((action) {
      unawaited(_handleNotificationAction(action));
    });

    _systemChannel.setMethodCallHandler((call) async {
      if (call.method == 'onDeepLink' && call.arguments is String) {
        _navigateToDeepLink(call.arguments as String);
      }
    });

    try {
      final initialRoute = await _systemChannel.invokeMethod<String>(
        'consumeInitialRoute',
      );
      if (initialRoute != null && initialRoute.isNotEmpty) {
        _navigateToDeepLink(initialRoute);
      }
    } catch (_) {
      // System channel unavailable on headless test hosts.
    }
  }

  Future<void> _handleNotificationAction(NotificationTapAction action) async {
    final uid = ref.read(activeUserIdProvider);
    if (action.actionId == QavahNotificationService.actionCompletePrayer &&
        action.sourceId.isNotEmpty) {
      final dateIso =
          action.dateIso ?? PrayerScheduleEngine.formatDateIso(DateTime.now());
      await ref
          .read(prayerRepositoryProvider)
          .toggleCompletion(
            userId: uid,
            prayerId: action.sourceId,
            dateIso: dateIso,
          );
      return;
    }

    if (action.actionId == QavahNotificationService.actionSnooze10m &&
        action.sourceId.isNotEmpty) {
      final prayers = ref.read(prayersStreamProvider).value ?? const [];
      final match = prayers.where((p) => p.id == action.sourceId).firstOrNull;
      await ref
          .read(notificationServiceProvider)
          .snoozePrayer(
            prayerId: action.sourceId,
            title: match?.title ?? 'Prayer reminder',
            soundKey: match?.soundKey ?? 'gentle_chime',
          );
      return;
    }

    _navigateToDeepLink(action.route);
  }

  void _navigateToDeepLink(String route) {
    if (!mounted) return;
    final router = ref.read(qavahRouterProvider);
    if (route == QavahRoutes.notifications) {
      router.push(QavahRoutes.notifications);
    } else {
      router.go(route);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      // Automatically re-lock biometric Private Journal whenever app leaves foreground.
      ref.read(journalUnlockedProvider.notifier).lock();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_notifSub?.cancel());
    super.dispose();
  }

  void _scheduleNativeSync() {
    unawaited(
      ref.read(nativeSyncCoordinatorProvider).syncNotificationsAndWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(qavahRouterProvider);

    // Keep Android notifications & Jetpack Glance widget synchronized with Drift
    ref
      ..listen(authUserProvider, (_, _) => _scheduleNativeSync())
      ..listen(prayersStreamProvider, (_, _) => _scheduleNativeSync())
      ..listen(prayerExceptionsStreamProvider, (_, _) => _scheduleNativeSync())
      ..listen(prayerCompletionsStreamProvider, (_, _) => _scheduleNativeSync())
      ..listen(fastingPlansStreamProvider, (_, _) => _scheduleNativeSync())
      ..listen(meditationsStreamProvider, (_, _) => _scheduleNativeSync())
      ..listen(userSettingsProvider, (_, _) => _scheduleNativeSync());

    return MaterialApp.router(
      title: 'Qavah',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: QavahTheme.light(),
      darkTheme: QavahTheme.dark(),
      routerConfig: router,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        final clampedScaler = mediaQuery.textScaler.clamp(
          minScaleFactor: 0.9,
          maxScaleFactor: 1.3,
        );
        return MediaQuery(
          data: mediaQuery.copyWith(textScaler: clampedScaler),
          child: QavahLaunchExperienceHost(
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
