import 'package:flutter/services.dart';

/// Purposeful, restrained Android haptic feedback honoring the user's
/// `hapticsEnabled` preference persisted in Drift.
abstract final class QavahHaptics {
  static Future<void> selection({required bool enabled}) async {
    if (!enabled) return;
    try {
      await HapticFeedback.selectionClick();
    } catch (_) {
      // Haptics unavailable on host platform/test runner.
    }
  }

  static Future<void> light({required bool enabled}) async {
    if (!enabled) return;
    try {
      await HapticFeedback.lightImpact();
    } catch (_) {}
  }

  static Future<void> confirm({required bool enabled}) async {
    if (!enabled) return;
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {}
  }
}
