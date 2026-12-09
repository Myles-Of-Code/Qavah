import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';

/// Builds complete Material 3 Light (default) and Dark monochrome themes
/// adhering strictly to `qavah_design_system.md`.
abstract final class QavahTheme {
  static ThemeData light() => _build(Brightness.light, QavahColors.light);

  static ThemeData dark() => _build(Brightness.dark, QavahColors.dark);

  static ThemeData _build(Brightness brightness, QavahColors tokens) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: tokens.primary,
      onPrimary: tokens.onPrimary,
      primaryContainer: tokens.primaryContainer,
      onPrimaryContainer: tokens.onPrimaryContainer,
      secondary: tokens.secondary,
      onSecondary: tokens.onSecondary,
      secondaryContainer: tokens.secondaryContainer,
      onSecondaryContainer: tokens.onSecondaryContainer,
      tertiary: tokens.tertiary,
      onTertiary: tokens.onTertiary,
      tertiaryContainer: tokens.tertiaryContainer,
      onTertiaryContainer: tokens.onTertiaryContainer,
      error: tokens.primary,
      onError: tokens.onPrimary,
      errorContainer: tokens.surfaceContainer,
      onErrorContainer: tokens.onSurface,
      surface: tokens.surface,
      onSurface: tokens.onSurface,
      surfaceContainerLowest: tokens.surfaceContainerLowest,
      surfaceContainerLow: tokens.surfaceContainerLow,
      surfaceContainer: tokens.surfaceContainer,
      surfaceContainerHigh: tokens.surfaceContainerHigh,
      surfaceContainerHighest: tokens.surfaceContainerHighest,
      onSurfaceVariant: tokens.onSurfaceVariant,
      outline: tokens.outline,
      outlineVariant: tokens.outlineVariant,
      inverseSurface: tokens.inverseSurface,
      onInverseSurface: tokens.inverseOnSurface,
      inversePrimary: tokens.onPrimary,
    );

    final textTheme = TextTheme(
      displayLarge: QavahTypography.displayLgMobile.copyWith(
        color: tokens.onSurface,
      ),
      headlineLarge: QavahTypography.headlineLgMobile.copyWith(
        color: tokens.onSurface,
      ),
      headlineMedium: QavahTypography.headlineMd.copyWith(
        color: tokens.onSurface,
      ),
      titleMedium: QavahTypography.titleMd.copyWith(color: tokens.onSurface),
      bodyMedium: QavahTypography.bodyMd.copyWith(color: tokens.onSurface),
      labelLarge: QavahTypography.labelLg.copyWith(color: tokens.onSurface),
      labelSmall: QavahTypography.labelSm.copyWith(
        color: tokens.onSurfaceVariant,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: QavahTypography.uiFont,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: tokens.background,
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[tokens],
      dividerTheme: DividerThemeData(
        color: tokens.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.surface,
        foregroundColor: tokens.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: tokens.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QavahRadii.lg),
          side: BorderSide(color: tokens.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: tokens.primary,
          foregroundColor: tokens.onPrimary,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(
            horizontal: QavahSpacing.gutterXl,
            vertical: QavahSpacing.gutterMd,
          ),
          textStyle: QavahTypography.labelLg,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: tokens.surfaceContainerLow,
          foregroundColor: tokens.onSurface,
          side: BorderSide(color: tokens.outlineVariant),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(
            horizontal: QavahSpacing.gutterLg,
            vertical: QavahSpacing.gutterMd,
          ),
          textStyle: QavahTypography.labelLg,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: tokens.onSurface,
          textStyle: QavahTypography.labelLg,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: tokens.surface,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(QavahRadii.lg),
          ),
        ),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: tokens.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: tokens.surfaceContainerLow,
        headerForegroundColor: tokens.onSurface,
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: tokens.onSurface,
          textStyle: QavahTypography.labelLg,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: tokens.onSurfaceVariant,
          textStyle: QavahTypography.labelLg,
        ),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: tokens.surface,
        dialBackgroundColor: tokens.surfaceContainerLow,
        hourMinuteColor: tokens.surfaceContainerHigh,
        hourMinuteTextColor: tokens.onSurface,
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: tokens.onSurface,
          textStyle: QavahTypography.labelLg,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: tokens.onSurfaceVariant,
          textStyle: QavahTypography.labelLg,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.surfaceContainerLow,
        hintStyle: QavahTypography.bodyMd.copyWith(color: tokens.outline),
        labelStyle: QavahTypography.labelSm.copyWith(
          color: tokens.onSurfaceVariant,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: QavahSpacing.gutterLg,
          vertical: QavahSpacing.gutterMd,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(QavahRadii.md),
          borderSide: BorderSide(color: tokens.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(QavahRadii.md),
          borderSide: BorderSide(color: tokens.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(QavahRadii.md),
          borderSide: BorderSide(color: tokens.primary, width: 1.5),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return tokens.onPrimary;
          }
          return tokens.onSurfaceVariant;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return tokens.primary;
          }
          return tokens.surfaceContainerHigh;
        }),
        trackOutlineColor: WidgetStatePropertyAll(tokens.outlineVariant),
      ),
    );
  }
}
