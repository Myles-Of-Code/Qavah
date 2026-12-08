import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';

/// Root Qavah application widget using Riverpod, `go_router`, and the
/// "Qavah — Monochrome Editorial" light/dark theme system.
class QavahApp extends ConsumerWidget {
  const QavahApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(qavahRouterProvider);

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
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
