import 'package:material_ui/material_ui.dart';

/// Spacing constants matching `qavah_design_system.md`.
abstract final class QavahSpacing {
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterLg = 16;
  static const double gutterXl = 24;
  static const double section = 32;
  static const double pageMargin = 20;

  /// Bottom clearance so floating bottom navigation pill never obscures content.
  static const double bottomNavClearance = 96;

  /// Reference mobile viewport width from the design system.
  static const double maxMobileContentWidth = 440;
}

/// Corner radii matching `qavah_design_system.md`.
abstract final class QavahRadii {
  static const double sm = 6;
  static const double standard = 10;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double full = 9999;
}

/// Motion timing and curves matching `qavah_design_system.md`.
/// Motion is unhurried and grounded — zero bouncing or decorative looping.
abstract final class QavahMotion {
  static const Duration stateChange = Duration(milliseconds: 120);
  static const Duration surfaceEnter = Duration(milliseconds: 260);
  static const Duration surfaceExit = Duration(milliseconds: 160);

  static const Curve stateChangeCurve = Curves.easeOut;
  static const Curve surfaceEnterCurve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve surfaceExitCurve = Cubic(0.3, 0.0, 1.0, 1.0);
}
