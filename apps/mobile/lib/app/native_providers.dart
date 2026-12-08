import 'dart:async';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/native/biometric_lock_service.dart';
import 'package:qavah_mobile/core/native/chime_audio_service.dart';
import 'package:qavah_mobile/core/native/device_calendar_service.dart';
import 'package:qavah_mobile/core/native/google_calendar_service.dart';
import 'package:qavah_mobile/core/native/notification_service.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/core/native/widget_sync_service.dart';

final permissionServiceProvider = Provider<QavahPermissionService>((ref) {
  return QavahPermissionService();
});

final chimeAudioServiceProvider = Provider<ChimeAudioService>((ref) {
  final service = ChimeAudioService();
  ref.onDispose(() {
    unawaited(service.dispose());
  });
  return service;
});

final biometricLockServiceProvider = Provider<BiometricLockService>((ref) {
  return LocalAuthBiometricService();
});

final notificationServiceProvider = Provider<QavahNotificationService>((ref) {
  final service = QavahNotificationService(
    database: ref.watch(qavahDatabaseProvider),
    permissionService: ref.watch(permissionServiceProvider),
  );
  ref.onDispose(service.dispose);
  return service;
});

final widgetSyncServiceProvider = Provider<WidgetSyncService>((ref) {
  return WidgetSyncService();
});

final deviceCalendarServiceProvider = Provider<DeviceCalendarService>((ref) {
  return DeviceCalendarService(database: ref.watch(qavahDatabaseProvider));
});

final googleCalendarServiceProvider = Provider<GoogleCalendarService>((ref) {
  return GoogleCalendarService(database: ref.watch(qavahDatabaseProvider));
});

/// Stream of active scheduled Android reminders stored in Drift.
final scheduledRemindersStreamProvider =
    StreamProvider<List<ScheduledReminder>>((ref) {
      final db = ref.watch(qavahDatabaseProvider);
      return (db.select(db.scheduledReminders)
            ..where((t) => t.active.equals(true))
            ..orderBy([(t) => OrderingTerm.asc(t.nextTriggerEpochMs)]))
          .watch();
    });

/// Session unlock state for the Private Journal when biometric lock is enabled.
/// Resets to `false` whenever the app moves to background (`paused`).
class JournalUnlockNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void unlock() => state = true;
  void lock() => state = false;
}

final journalUnlockedProvider = NotifierProvider<JournalUnlockNotifier, bool>(
  JournalUnlockNotifier.new,
);

/// Helper to read whether haptics are currently enabled in persisted settings.
final hapticsEnabledProvider = Provider<bool>((ref) {
  return ref.watch(userSettingsProvider).value?.hapticsEnabled ?? true;
});

/// Coordinates live rescheduling of Android local notifications and refreshing
/// the Jetpack Glance home-screen widget whenever prayers, fasts, meditations,
/// or notification settings change.
class NativeSyncCoordinator {
  NativeSyncCoordinator(this._ref);

  final Ref _ref;

  Future<void> syncNotificationsAndWidget() async {
    final authUser = _ref.read(authUserProvider).value;
    final settings = _ref.read(userSettingsProvider).value;
    final prayers = _ref.read(prayersStreamProvider).value ?? const <Prayer>[];
    final exceptions =
        _ref.read(prayerExceptionsStreamProvider).value ??
        const <PrayerException>[];
    final completions =
        _ref.read(prayerCompletionsStreamProvider).value ??
        const <PrayerCompletion>[];
    final fasts =
        _ref.read(fastingPlansStreamProvider).value ?? const <FastingPlan>[];
    final meditations =
        _ref.read(meditationsStreamProvider).value ?? const <Meditation>[];

    final isSignedIn = authUser != null;
    await _ref
        .read(widgetSyncServiceProvider)
        .pushSnapshot(
          isSignedIn: isSignedIn,
          prayers: prayers,
          exceptions: exceptions,
          completions: completions,
        );

    final notifEnabled = isSignedIn && (settings?.notificationsEnabled ?? true);
    await _ref
        .read(notificationServiceProvider)
        .rescheduleAll(
          notificationsEnabled: notifEnabled,
          prayers: prayers,
          exceptions: exceptions,
          completions: completions,
          fastingPlans: fasts,
          meditations: meditations,
        );
  }
}

final nativeSyncCoordinatorProvider = Provider<NativeSyncCoordinator>((ref) {
  return NativeSyncCoordinator(ref);
});
