import 'package:material_ui/material_ui.dart';

/// Complete monochrome color token extension implementing
/// "Qavah — Monochrome Editorial" in both Light (default) and Dark modes.
@immutable
class QavahColors extends ThemeExtension<QavahColors> {
  const QavahColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.inverseSurface,
    required this.inverseOnSurface,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color inverseSurface;
  final Color inverseOnSurface;

  static const QavahColors light = QavahColors(
    primary: Color(0xFF0A0A0C),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF1C1C1E),
    onPrimaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFF3A3A3C),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFEFEFF2),
    onSecondaryContainer: Color(0xFF1C1C1E),
    tertiary: Color(0xFF1C1C1E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFE5E5EA),
    onTertiaryContainer: Color(0xFF0A0A0C),
    background: Color(0xFFFFFFFF),
    onBackground: Color(0xFF0A0A0C),
    surface: Color(0xFFFFFFFF),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF5F5F7),
    surfaceContainer: Color(0xFFEFEFF2),
    surfaceContainerHigh: Color(0xFFE5E5EA),
    surfaceContainerHighest: Color(0xFFD1D1D6),
    onSurface: Color(0xFF0A0A0C),
    onSurfaceVariant: Color(0xFF55555A),
    outline: Color(0xFF6E6E73),
    outlineVariant: Color(0xFFE5E5EA),
    inverseSurface: Color(0xFF0A0A0C),
    inverseOnSurface: Color(0xFFFFFFFF),
  );

  static const QavahColors dark = QavahColors(
    primary: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF0A0A0C),
    primaryContainer: Color(0xFFE5E5EA),
    onPrimaryContainer: Color(0xFF0A0A0C),
    secondary: Color(0xFFD1D1D6),
    onSecondary: Color(0xFF0A0A0C),
    secondaryContainer: Color(0xFF2C2C2E),
    onSecondaryContainer: Color(0xFFF2F2F7),
    tertiary: Color(0xFFE5E5EA),
    onTertiary: Color(0xFF0A0A0C),
    tertiaryContainer: Color(0xFF3A3A3C),
    onTertiaryContainer: Color(0xFFFFFFFF),
    background: Color(0xFF0A0A0C),
    onBackground: Color(0xFFFFFFFF),
    surface: Color(0xFF0A0A0C),
    surfaceContainerLowest: Color(0xFF000000),
    surfaceContainerLow: Color(0xFF141416),
    surfaceContainer: Color(0xFF1C1C1E),
    surfaceContainerHigh: Color(0xFF2C2C2E),
    surfaceContainerHighest: Color(0xFF3A3A3C),
    onSurface: Color(0xFFFFFFFF),
    onSurfaceVariant: Color(0xFFAEAEB2),
    outline: Color(0xFF8E8E93),
    outlineVariant: Color(0xFF2C2C2E),
    inverseSurface: Color(0xFFFFFFFF),
    inverseOnSurface: Color(0xFF0A0A0C),
  );

  static QavahColors of(BuildContext context) {
    return Theme.of(context).extension<QavahColors>() ??
        (Theme.of(context).brightness == Brightness.dark ? dark : light);
  }

  @override
  QavahColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? tertiary,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? inverseSurface,
    Color? inverseOnSurface,
  }) {
    return QavahColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      tertiaryContainer: tertiaryContainer ?? this.tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer ?? this.onTertiaryContainer,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      inverseSurface: inverseSurface ?? this.inverseSurface,
      inverseOnSurface: inverseOnSurface ?? this.inverseOnSurface,
    );
  }

  @override
  QavahColors lerp(ThemeExtension<QavahColors>? other, double t) {
    if (other is! QavahColors) {
      return this;
    }
    return QavahColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      onPrimaryContainer: Color.lerp(
        onPrimaryContainer,
        other.onPrimaryContainer,
        t,
      )!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      secondaryContainer: Color.lerp(
        secondaryContainer,
        other.secondaryContainer,
        t,
      )!,
      onSecondaryContainer: Color.lerp(
        onSecondaryContainer,
        other.onSecondaryContainer,
        t,
      )!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      tertiaryContainer: Color.lerp(
        tertiaryContainer,
        other.tertiaryContainer,
        t,
      )!,
      onTertiaryContainer: Color.lerp(
        onTertiaryContainer,
        other.onTertiaryContainer,
        t,
      )!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceContainerLowest: Color.lerp(
        surfaceContainerLowest,
        other.surfaceContainerLowest,
        t,
      )!,
      surfaceContainerLow: Color.lerp(
        surfaceContainerLow,
        other.surfaceContainerLow,
        t,
      )!,
      surfaceContainer: Color.lerp(
        surfaceContainer,
        other.surfaceContainer,
        t,
      )!,
      surfaceContainerHigh: Color.lerp(
        surfaceContainerHigh,
        other.surfaceContainerHigh,
        t,
      )!,
      surfaceContainerHighest: Color.lerp(
        surfaceContainerHighest,
        other.surfaceContainerHighest,
        t,
      )!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant: Color.lerp(
        onSurfaceVariant,
        other.onSurfaceVariant,
        t,
      )!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      inverseSurface: Color.lerp(inverseSurface, other.inverseSurface, t)!,
      inverseOnSurface: Color.lerp(
        inverseOnSurface,
        other.inverseOnSurface,
        t,
      )!,
    );
  }
}
