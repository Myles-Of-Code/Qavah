import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';

enum QavahPermissionOutcome { granted, denied, permanentlyDenied }

/// Just-in-time Android runtime permission coordinator.
///
/// Never requests permissions at app startup or onboarding; prompts only at
/// the moment a user enables reminders or device calendar sync.
class QavahPermissionService {
  static const _systemChannel = MethodChannel('com.coretech.qavah/system');

  Future<QavahPermissionOutcome> checkNotifications() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return QavahPermissionOutcome.granted;
    }
    try {
      return _mapStatus(await Permission.notification.status);
    } on MissingPluginException {
      return QavahPermissionOutcome.denied;
    }
  }

  Future<QavahPermissionOutcome> requestNotifications() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return QavahPermissionOutcome.granted;
    }
    try {
      return _mapStatus(await Permission.notification.request());
    } on MissingPluginException {
      return QavahPermissionOutcome.denied;
    }
  }

  Future<bool> isExactAlarmAllowed() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return true;
    }
    try {
      final status = await Permission.scheduleExactAlarm.status;
      return status.isGranted;
    } catch (_) {
      return true;
    }
  }

  Future<void> openExactAlarmSettings() async {
    try {
      await _systemChannel.invokeMethod<bool>('openExactAlarmSettings');
    } catch (_) {
      await openAppSettings();
    }
  }

  Future<QavahPermissionOutcome> checkCalendar() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return QavahPermissionOutcome.denied;
    }
    return _mapStatus(await Permission.calendarFullAccess.status);
  }

  Future<QavahPermissionOutcome> requestCalendar() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return QavahPermissionOutcome.denied;
    }
    return _mapStatus(await Permission.calendarFullAccess.request());
  }

  Future<QavahPermissionOutcome> checkContacts() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return QavahPermissionOutcome.denied;
    }
    return _mapStatus(await Permission.contacts.status);
  }

  Future<QavahPermissionOutcome> requestContacts() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return QavahPermissionOutcome.denied;
    }
    return _mapStatus(await Permission.contacts.request());
  }

  Future<bool> openAndroidAppSettings() => openAppSettings();

  /// Displays a calm monochrome explanation before invoking the Android OS
  /// permission prompt (or guiding to Settings if permanently denied).
  static Future<bool> showRationaleSheet(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String message,
    required String allowLabel,
    bool openSettingsInstead = false,
  }) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      builder: (ctx) {
        final colors = QavahColors.of(ctx);
        return Padding(
          padding: const EdgeInsets.all(QavahSpacing.gutterXl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Icon(icon, color: colors.onSurface),
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterMd),
              Text(
                title,
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterXs),
              Text(
                message,
                style: QavahTypography.bodyMd.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterLg),
              QavahPillButton(
                label: openSettingsInstead
                    ? 'Open Android Settings'
                    : allowLabel,
                expanded: true,
                onPressed: () => Navigator.of(ctx).pop(true),
              ),
              const SizedBox(height: QavahSpacing.gutterXs),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(
                  'Not now',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
    return result == true;
  }

  static QavahPermissionOutcome _mapStatus(PermissionStatus status) {
    if (status.isGranted || status.isLimited || status.isProvisional) {
      return QavahPermissionOutcome.granted;
    }
    if (status.isPermanentlyDenied || status.isRestricted) {
      return QavahPermissionOutcome.permanentlyDenied;
    }
    return QavahPermissionOutcome.denied;
  }
}
