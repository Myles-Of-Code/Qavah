import 'package:material_ui/material_ui.dart';

/// Canonical typography scale for "Qavah — Monochrome Editorial".
///
/// Uses locally bundled OFL 1.1 fonts (`Inter`, `Newsreader`, `NotoSerif`,
/// `NotoSerifHebrew`, `DMSerifDisplay`) — zero runtime font downloading.
abstract final class QavahTypography {
  static const String uiFont = 'Inter';
  static const String scriptureFont = 'Newsreader';
  static const String greekFont = 'NotoSerif';
  static const String hebrewFont = 'NotoSerifHebrew';
  static const String editorialDisplayFont = 'DMSerifDisplay';

  static const TextStyle displayLgMobile = TextStyle(
    fontFamily: uiFont,
    fontSize: 32,
    height: 38 / 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
  );

  static const TextStyle headlineLgMobile = TextStyle(
    fontFamily: uiFont,
    fontSize: 28,
    height: 34 / 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static const TextStyle headlineMd = TextStyle(
    fontFamily: uiFont,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  static const TextStyle scriptureLg = TextStyle(
    fontFamily: scriptureFont,
    fontSize: 20,
    height: 32 / 20,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const TextStyle scriptureMd = TextStyle(
    fontFamily: scriptureFont,
    fontSize: 17,
    height: 28 / 17,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const TextStyle titleMd = TextStyle(
    fontFamily: uiFont,
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: uiFont,
    fontSize: 14,
    height: 21 / 14,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
  );

  static const TextStyle labelLg = TextStyle(
    fontFamily: uiFont,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamily: uiFont,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  static const TextStyle hebrewLemma = TextStyle(
    fontFamily: hebrewFont,
    fontSize: 22,
    height: 1.4,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle greekLemma = TextStyle(
    fontFamily: greekFont,
    fontSize: 20,
    height: 1.4,
    fontWeight: FontWeight.w400,
  );

  /// Applies tabular numerals for countdowns, clock times, fasting day counters,
  /// calendar dates, and verse superscripts.
  static TextStyle tabular(TextStyle base) {
    return base.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  }
}
