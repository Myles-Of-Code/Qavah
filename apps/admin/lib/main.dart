import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/admin_providers.dart';
import 'app/admin_router.dart';
import 'core/firebase/admin_firebase.dart';
import 'core/theme/admin_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final firebaseReady = await AdminFirebaseBootstrap.initialize();
  runApp(
    ProviderScope(
      overrides: [firebaseReadyProvider.overrideWithValue(firebaseReady)],
      child: const QavahAdminApp(),
    ),
  );
}

class QavahAdminApp extends ConsumerWidget {
  const QavahAdminApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(adminRouterProvider);
    final themeMode = ref.watch(adminThemeModeProvider);

    return MaterialApp.router(
      title: 'Qavah Admin',
      debugShowCheckedModeBanner: false,
      theme: QavahAdminTheme.light(),
      darkTheme: QavahAdminTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
