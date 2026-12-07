import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/widgets/qavah_logo_mark.dart';

const String _rawEnvironment = String.fromEnvironment(
  'QAVAH_ENV',
  defaultValue: 'dev',
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    QavahFoundationApp(environment: QavahEnvironment.fromKey(_rawEnvironment)),
  );
}

/// Phase 1 minimal monochrome foundation shell.
///
/// Full design system tokens, bundled fonts, Riverpod providers, Drift storage,
/// Firebase integration, and feature screens are introduced in Phases 2–6.
class QavahFoundationApp extends StatefulWidget {
  const QavahFoundationApp({
    super.key,
    this.environment = QavahEnvironment.dev,
  });

  final QavahEnvironment environment;

  @override
  State<QavahFoundationApp> createState() => _QavahFoundationAppState();
}

class _QavahFoundationAppState extends State<QavahFoundationApp> {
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
      home: _FoundationBootScreen(
        environment: widget.environment,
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

class _FoundationBootScreen extends StatelessWidget {
  const _FoundationBootScreen({
    required this.environment,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final QavahEnvironment environment;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    key: const Key('theme_toggle_button'),
                    tooltip: isDarkMode
                        ? 'Switch to light mode'
                        : 'Switch to dark mode',
                    onPressed: onToggleTheme,
                    style: IconButton.styleFrom(
                      backgroundColor: colors.surfaceContainerLow,
                      foregroundColor: colors.onSurface,
                      side: BorderSide(color: colors.outlineVariant),
                    ),
                    icon: Icon(
                      isDarkMode
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 390),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const QavahLogoMark(),
                      const SizedBox(height: 16),
                      Text(
                        'Qavah',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.6,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Spiritual rhythm companion',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: colors.outlineVariant),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Phase 1 foundation ready',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Environment: ${environment.key} · Application ID: com.coretech.qavah',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.45,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
