import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/presentation/phase2_auth_gate.dart';

const String _rawEnvironment = String.fromEnvironment(
  'QAVAH_ENV',
  defaultValue: 'dev',
);

const bool _useFirebaseEmulators = bool.fromEnvironment(
  'USE_FIREBASE_EMULATORS',
  defaultValue: false,
);

const String _googleServerClientId = String.fromEnvironment(
  'GOOGLE_OAUTH_CLIENT_ID_WEB',
  defaultValue: '',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final environment = QavahEnvironment.fromKey(_rawEnvironment);
  final bootstrapResult = await FirebaseBootstrap.initialize(
    environment: environment,
    useEmulators: _useFirebaseEmulators,
  );

  final authRepository = bootstrapResult.isConfigured
      ? FirebaseAuthRepository(
          googleServerClientId: _googleServerClientId.isEmpty
              ? null
              : _googleServerClientId,
        )
      : null;

  runApp(
    QavahApp(bootstrapResult: bootstrapResult, authRepository: authRepository),
  );
}

/// Phase 2 Qavah application entry point wired to Firebase Foundation.
///
/// Full Design System fonts/tokens, Riverpod providers, `go_router`, and Drift
/// offline database are introduced in Phase 3; spiritual feature screens follow
/// in Phase 4.
class QavahApp extends StatefulWidget {
  const QavahApp({
    super.key,
    required this.bootstrapResult,
    this.authRepository,
  });

  final FirebaseBootstrapResult bootstrapResult;
  final AuthRepository? authRepository;

  @override
  State<QavahApp> createState() => _QavahAppState();
}

class _QavahAppState extends State<QavahApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qavah',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: _buildMonochromeTheme(Brightness.light),
      darkTheme: _buildMonochromeTheme(Brightness.dark),
      home: Phase2AuthGate(
        bootstrapResult: widget.bootstrapResult,
        authRepository: widget.authRepository,
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

ThemeData _buildMonochromeTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final background = Color(
    isDark ? QavahPalette.darkBackground : QavahPalette.lightBackground,
  );
  final primary = Color(
    isDark ? QavahPalette.darkPrimary : QavahPalette.lightPrimary,
  );
  final onPrimary = Color(
    isDark ? QavahPalette.darkOnPrimary : QavahPalette.lightOnPrimary,
  );
  final surfaceLow = Color(
    isDark ? QavahPalette.darkSurfaceLow : QavahPalette.lightSurfaceLow,
  );
  final border = Color(
    isDark ? QavahPalette.darkBorder : QavahPalette.lightBorder,
  );
  final secondaryText = Color(
    isDark ? QavahPalette.darkSecondaryText : QavahPalette.lightSecondaryText,
  );

  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: primary,
    onPrimary: onPrimary,
    secondary: Color(
      isDark ? QavahPalette.darkSurfaceHigh : QavahPalette.lightSecondary,
    ),
    onSecondary: onPrimary,
    error: primary,
    onError: onPrimary,
    surface: background,
    onSurface: primary,
    surfaceContainerLow: surfaceLow,
    onSurfaceVariant: secondaryText,
    outlineVariant: border,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
  );
}
