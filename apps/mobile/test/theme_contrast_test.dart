import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_theme.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';

double _relativeLuminance(Color c) {
  double linearize(double channel) {
    return channel <= 0.03928
        ? channel / 12.92
        : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
  }

  final r = linearize(c.r);
  final g = linearize(c.g);
  final b = linearize(c.b);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

double _contrastRatio(Color foreground, Color background) {
  final l1 = _relativeLuminance(foreground);
  final l2 = _relativeLuminance(background);
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  group('Qavah — Monochrome Editorial Theme & WCAG AA Contrast', () {
    test(
      'light theme meets WCAG AA (>= 4.5:1) for primary and secondary text',
      () {
        const c = QavahColors.light;
        expect(
          _contrastRatio(c.onSurface, c.background),
          greaterThanOrEqualTo(15.0),
        );
        expect(
          _contrastRatio(c.onSurfaceVariant, c.background),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          _contrastRatio(c.onSurfaceVariant, c.surfaceContainerLow),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          _contrastRatio(c.onPrimary, c.primary),
          greaterThanOrEqualTo(15.0),
        );
      },
    );

    test(
      'dark theme meets WCAG AA (>= 4.5:1) for primary and secondary text',
      () {
        const c = QavahColors.dark;
        expect(
          _contrastRatio(c.onSurface, c.background),
          greaterThanOrEqualTo(15.0),
        );
        expect(
          _contrastRatio(c.onSurfaceVariant, c.background),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          _contrastRatio(c.onSurfaceVariant, c.surfaceContainerLow),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          _contrastRatio(c.onSurfaceVariant, c.surfaceContainer),
          greaterThanOrEqualTo(4.5),
        );
        expect(
          _contrastRatio(c.onPrimary, c.primary),
          greaterThanOrEqualTo(15.0),
        );
      },
    );

    test(
      'uses bundled Inter and Newsreader fonts with tabular numerals support',
      () {
        final light = QavahTheme.light();
        final dark = QavahTheme.dark();

        expect(light.textTheme.bodyMedium?.fontFamily, QavahTypography.uiFont);
        expect(dark.textTheme.bodyMedium?.fontFamily, QavahTypography.uiFont);
        expect(
          QavahTypography.scriptureLg.fontFamily,
          QavahTypography.scriptureFont,
        );
        expect(
          QavahTypography.hebrewLemma.fontFamily,
          QavahTypography.hebrewFont,
        );
        expect(
          QavahTypography.greekLemma.fontFamily,
          QavahTypography.greekFont,
        );

        final tabularStyle = QavahTypography.tabular(QavahTypography.labelSm);
        expect(tabularStyle.fontFeatures, isNotEmpty);
      },
    );
  });
}
