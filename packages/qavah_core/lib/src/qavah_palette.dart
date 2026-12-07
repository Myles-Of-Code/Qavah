/// Canonical monochrome hex constants for the "Qavah — Monochrome Editorial"
/// design system. Pure ARGB integer values allow sharing across Dart packages
/// without introducing a Flutter dependency.
abstract final class QavahPalette {
  // Light mode (default)
  static const int lightBackground = 0xFFFFFFFF;
  static const int lightPrimary = 0xFF0A0A0C;
  static const int lightOnPrimary = 0xFFFFFFFF;
  static const int lightSecondary = 0xFF3A3A3C;
  static const int lightDeepCharcoal = 0xFF1C1C1E;
  static const int lightSurfaceLow = 0xFFF5F5F7;
  static const int lightSurface = 0xFFEFEFF2;
  static const int lightSurfaceHigh = 0xFFE5E5EA;
  static const int lightBorder = 0xFFE5E5EA;
  static const int lightSecondaryText = 0xFF55555A;

  // Dark mode (full monochrome parity)
  static const int darkBackground = 0xFF0A0A0C;
  static const int darkPrimary = 0xFFFFFFFF;
  static const int darkOnPrimary = 0xFF0A0A0C;
  static const int darkSurfaceLow = 0xFF141416;
  static const int darkSurface = 0xFF1C1C1E;
  static const int darkSurfaceHigh = 0xFF2C2C2E;
  static const int darkBorder = 0xFF2C2C2E;
  static const int darkSecondaryText = 0xFFAEAEB2;
}
