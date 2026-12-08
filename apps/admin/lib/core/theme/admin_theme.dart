import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

/// Monochrome Editorial design tokens and shared theme for Qavah Admin Web.
class QavahAdminTheme {
  QavahAdminTheme._();

  static const Color lightBg = Color(QavahPalette.lightBackground);
  static const Color lightSurface = Color(QavahPalette.lightSurface);
  static const Color lightInk = Color(QavahPalette.lightPrimary);
  static const Color lightMuted = Color(QavahPalette.lightSecondaryText);
  static const Color lightBorder = Color(QavahPalette.lightBorder);

  static const Color darkBg = Color(QavahPalette.darkBackground);
  static const Color darkSurface = Color(QavahPalette.darkSurface);
  static const Color darkInk = Color(QavahPalette.darkPrimary);
  static const Color darkMuted = Color(QavahPalette.darkSecondaryText);
  static const Color darkBorder = Color(QavahPalette.darkBorder);

  static ThemeData light() => _build(
    brightness: Brightness.light,
    background: lightBg,
    surface: lightSurface,
    ink: lightInk,
    muted: lightMuted,
    border: lightBorder,
    onPrimary: const Color(QavahPalette.lightOnPrimary),
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    background: darkBg,
    surface: darkSurface,
    ink: darkInk,
    muted: darkMuted,
    border: darkBorder,
    onPrimary: const Color(QavahPalette.darkOnPrimary),
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color ink,
    required Color muted,
    required Color border,
    required Color onPrimary,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: ink,
      onPrimary: onPrimary,
      secondary: muted,
      onSecondary: onPrimary,
      error: ink,
      onError: onPrimary,
      surface: surface,
      onSurface: ink,
      outline: border,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: 'Inter',
      dividerColor: border,
      textTheme: TextTheme(
        displaySmall: TextStyle(
          fontFamily: 'Newsreader',
          fontSize: 28,
          fontWeight: FontWeight.w500,
          color: ink,
          letterSpacing: -0.4,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Newsreader',
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: ink,
          letterSpacing: -0.3,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
        titleMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          color: ink,
          height: 1.45,
        ),
        bodySmall: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          color: muted,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: ink, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ink,
          foregroundColor: onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          side: BorderSide(color: border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: border),
        ),
      ),
    );
  }

  static TextStyle tabularNumeric(
    BuildContext context, {
    double fontSize = 28,
  }) {
    return TextStyle(
      fontFamily: 'Inter',
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: Theme.of(context).colorScheme.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}

/// Hairline editorial surface card matching Qavah mobile aesthetic.
class AdminPanelCard extends StatelessWidget {
  const AdminPanelCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: scheme.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Monochrome pill badge for roles, statuses, and environments.
class AdminMonochromeBadge extends StatelessWidget {
  const AdminMonochromeBadge({
    super.key,
    required this.label,
    this.inverted = false,
  });

  final String label;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: inverted ? scheme.primary : scheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: inverted ? scheme.primary : scheme.outline),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.7,
          color: inverted ? scheme.onPrimary : scheme.onSurface,
        ),
      ),
    );
  }
}
