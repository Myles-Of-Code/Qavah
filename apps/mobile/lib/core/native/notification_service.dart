import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/native/chime_audio_service.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

@immutable
class NotificationTapAction {
  const NotificationTapAction({
    required this.route,
    required this.sourceType,
    required this.sourceId,
    this.actionId,
    this.dateIso,
  });

  final String route;
  final String sourceType;
  final String sourceId;
  final String? actionId;
  final String? dateIso;

  String encodePayload() => jsonEncode({
    'route': route,
    'type': sourceType,
    'id': sourceId,
    if (dateIso != null) 'dateIso': dateIso,
  });

  static NotificationTapAction? parse(String? payload, {String? actionId}) {
    if (payload == null || payload.trim().isEmpty) return null;
    try {
      final map = jsonDecode(payload) as Map<String, dynamic>;
      return NotificationTapAction(
        route: (map['route'] as String?) ?? '/home',
        sourceType: (map['type'] as String?) ?? 'prayer',
        sourceId: (map['id'] as String?) ?? '',
        dateIso: map['dateIso'] as String?,
        actionId: actionId,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Real Android local notification & exact/inexact alarm scheduler backed by
/// `flutter_local_notifications`, `timezone`, and Drift `ScheduledReminders`.
class QavahNotificationService {
  QavahNotificationService({
    required this.database,
    required this.permissionService,
    FlutterLocalNotificationsPlugin? plugin,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const String actionCompletePrayer = 'qavah_complete_prayer';
  static const String actionSnooze10m = 'qavah_snooze_10m';

  final QavahDatabase database;
  final QavahPermissionService permissionService;
  final FlutterLocalNotificationsPlugin _plugin;
  final _tapController = StreamController<NotificationTapAction>.broadcast();

  bool _initialized = false;

  Stream<NotificationTapAction> get onNotificationAction =>
      _tapController.stream;

  /// Deterministic positive 31-bit integer ID for stable cancellation/rescheduling.
  static int deterministicId(String key) {
    var hash = 2166136261;
    for (final unit in key.codeUnits) {
      hash ^= unit;
      hash = (hash * 16777619) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }

  /// Resolves the Android NotificationChannel ID bound to the user's selected
  /// raw audio resource (`res/raw/<soundKey>.wav`) or silent channel.
  static String channelIdFor({
    required String category,
    required String soundKey,
  }) {
    final normalized = QavahChimeCatalog.byKey(soundKey).key;
    return 'qavah_${category}_$normalized';
  }

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    tz_data.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
        onDidReceiveNotificationResponse: (response) {
          final parsed = NotificationTapAction.parse(
            response.payload,
            actionId: response.actionId,
          );
          if (parsed != null) {
            _tapController.add(parsed);
          }
        },
      );

      final launchDetails = await _plugin.getNotificationAppLaunchDetails();
      if (launchDetails?.didNotificationLaunchApp == true) {
        final response = launchDetails!.notificationResponse;
        final parsed = NotificationTapAction.parse(
          response?.payload,
          actionId: response?.actionId,
        );
        if (parsed != null) {
          _tapController.add(parsed);
        }
      }
    } catch (_) {
      // Safe no-op in headless unit tests.
    }
  }

  NotificationDetails _buildDetails({
    required String category,
    required String channelName,
    required String channelDescription,
    required String soundKey,
    bool includePrayerActions = false,
  }) {
    final chime = QavahChimeCatalog.byKey(soundKey);
    final android = AndroidNotificationDetails(
      channelIdFor(category: category, soundKey: chime.key),
      '$channelName (${chime.label})',
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: !chime.isSilent,
      sound: chime.isSilent
          ? null
          : RawResourceAndroidNotificationSound(chime.key),
      actions: includePrayerActions
          ? const [
              AndroidNotificationAction(
                actionCompletePrayer,
                'Complete',
                showsUserInterface: true,
              ),
              AndroidNotificationAction(
                actionSnooze10m,
                'Snooze 10m',
                showsUserInterface: true,
              ),
            ]
          : null,
    );
    return NotificationDetails(android: android);
  }

  /// Reschedules upcoming 7-day reminders across Prayers, Active Fasts, and
  /// Meditations, persisting active trigger entries into Drift `ScheduledReminders`.
  Future<int> rescheduleAll({
    required bool notificationsEnabled,
    required List<Prayer> prayers,
    required List<PrayerException> exceptions,
    required List<PrayerCompletion> completions,
    required List<FastingPlan> fastingPlans,
    required List<Meditation> meditations,
    DateTime? nowOverride,
  }) async {
    await initialize();

    // Clear old OS alarms and Drift scheduled reminder index
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        await _plugin.cancelAll();
      } catch (_) {}
    }
    await database.delete(database.scheduledReminders).go();

    if (!notificationsEnabled) return 0;

    final now = nowOverride ?? DateTime.now();
    final exactAllowed = await permissionService.isExactAlarmAllowed();
    final scheduleMode = exactAllowed
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;

    final completedKeys = completions
        .map((c) => '${c.prayerId}::${c.dateIso}')
        .toSet();
    final prayerSpecs = prayers.map(PrayerRepository.toSpec).toList();
    final exceptionSpecs = exceptions
        .map(PrayerRepository.toExceptionSpec)
        .toList();
    final prayerById = {for (final p in prayers) p.id: p};

    final records = <ScheduledRemindersCompanion>[];
    var scheduledCount = 0;

    // 1. Schedule Prayer Reminders for the next 7 days
    for (var dayOffset = 0; dayOffset < 7; dayOffset++) {
      final date = DateTime(
        now.year,
        now.month,
        now.day,
      ).add(Duration(days: dayOffset));
      final dateIso = PrayerScheduleEngine.formatDateIso(date);
      final completedForDay = {
        for (final p in prayers)
          if (completedKeys.contains('${p.id}::$dateIso')) p.id,
      };
      final occurrences = PrayerScheduleEngine.occurrencesForDate(
        date: date,
        prayers: prayerSpecs,
        exceptions: exceptionSpecs,
        completedPrayerIdsOnDate: completedForDay,
      );

      for (final occ in occurrences) {
        if (occ.isCompleted) continue;
        final prayer = prayerById[occ.prayerId];
        if (prayer == null || !prayer.reminderEnabled) continue;

        final trigger = occ.scheduledAt.subtract(
          Duration(minutes: prayer.reminderMinutesBefore),
        );
        if (!trigger.isAfter(now)) continue;

        final remId = 'prayer::${prayer.id}::$dateIso';
        final notifId = deterministicId(remId);
        final payload = NotificationTapAction(
          route: '/prayer',
          sourceType: 'prayer',
          sourceId: prayer.id,
          dateIso: dateIso,
        ).encodePayload();

        final leadText = prayer.reminderMinutesBefore == 0
            ? 'Time for ${occ.title}.'
            : 'Starting in ${prayer.reminderMinutesBefore} min · ${PrayerScheduleEngine.formatMinutesOfDay(occ.timeOfDayMinutes)}';

        await _scheduleSingle(
          id: notifId,
          title: occ.title,
          body: leadText,
          trigger: trigger,
          scheduleMode: scheduleMode,
          payload: payload,
          details: _buildDetails(
            category: 'prayers',
            channelName: 'Prayer Reminders',
            channelDescription: 'Scheduled daily and weekly prayer reminders',
            soundKey: prayer.soundKey,
            includePrayerActions: true,
          ),
        );

        records.add(
          ScheduledRemindersCompanion.insert(
            id: remId,
            sourceType: 'prayer',
            sourceId: prayer.id,
            notificationId: notifId,
            nextTriggerEpochMs: trigger.millisecondsSinceEpoch,
            soundKey: Value(prayer.soundKey),
            active: const Value(true),
          ),
        );
        scheduledCount++;
      }
    }

    // 2. Schedule Active Fasting Check-In Reminders (next 7 days)
    for (final plan in fastingPlans) {
      final times = _parseReminderTimes(plan.reminderTimesJson);
      for (var dayOffset = 0; dayOffset < 7; dayOffset++) {
        final date = DateTime(
          now.year,
          now.month,
          now.day,
        ).add(Duration(days: dayOffset));
        final dateIso = PrayerScheduleEngine.formatDateIso(date);
        if (dateIso.compareTo(plan.startDateIso) < 0 ||
            dateIso.compareTo(plan.endDateIso) > 0) {
          continue;
        }
        for (var idx = 0; idx < times.length; idx++) {
          final mins = times[idx];
          final trigger = DateTime(
            date.year,
            date.month,
            date.day,
            mins ~/ 60,
            mins % 60,
          );
          if (!trigger.isAfter(now)) continue;

          final remId = 'fasting::${plan.id}::$dateIso::$idx';
          final notifId = deterministicId(remId);
          final payload = NotificationTapAction(
            route: '/prayer',
            sourceType: 'fasting',
            sourceId: plan.id,
            dateIso: dateIso,
          ).encodePayload();

          await _scheduleSingle(
            id: notifId,
            title: plan.title,
            body: '${plan.fastingType} check-in reminder',
            trigger: trigger,
            scheduleMode: scheduleMode,
            payload: payload,
            details: _buildDetails(
              category: 'fasting',
              channelName: 'Fasting Reminders',
              channelDescription: 'Daily fasting check-in reminders',
              soundKey: 'morning_bell',
            ),
          );

          records.add(
            ScheduledRemindersCompanion.insert(
              id: remId,
              sourceType: 'fasting',
              sourceId: plan.id,
              notificationId: notifId,
              nextTriggerEpochMs: trigger.millisecondsSinceEpoch,
              soundKey: const Value('morning_bell'),
              active: const Value(true),
            ),
          );
          scheduledCount++;
        }
      }
    }

    // 3. Schedule Enabled Scripture Meditations (next 7 days)
    for (final med in meditations) {
      if (!med.reminderEnabled || med.scheduledMinutes == null) continue;
      final mins = med.scheduledMinutes!;
      for (var dayOffset = 0; dayOffset < 7; dayOffset++) {
        final date = DateTime(
          now.year,
          now.month,
          now.day,
        ).add(Duration(days: dayOffset));
        final dateIso = PrayerScheduleEngine.formatDateIso(date);
        final trigger = DateTime(
          date.year,
          date.month,
          date.day,
          mins ~/ 60,
          mins % 60,
        );
        if (!trigger.isAfter(now)) continue;

        final remId = 'meditation::${med.id}::$dateIso';
        final notifId = deterministicId(remId);
        final payload = NotificationTapAction(
          route: '/bible',
          sourceType: 'meditation',
          sourceId: med.id,
          dateIso: dateIso,
        ).encodePayload();

        await _scheduleSingle(
          id: notifId,
          title: 'Meditate: ${med.scriptureRef}',
          body: med.reflectionNote.isNotEmpty
              ? med.reflectionNote
              : 'Scheduled Scripture meditation reminder',
          trigger: trigger,
          scheduleMode: scheduleMode,
          payload: payload,
          details: _buildDetails(
            category: 'meditations',
            channelName: 'Meditation Reminders',
            channelDescription: 'Scheduled Scripture meditation reminders',
            soundKey: 'quiet_bowl',
          ),
        );

        records.add(
          ScheduledRemindersCompanion.insert(
            id: remId,
            sourceType: 'meditation',
            sourceId: med.id,
            notificationId: notifId,
            nextTriggerEpochMs: trigger.millisecondsSinceEpoch,
            soundKey: const Value('quiet_bowl'),
            active: const Value(true),
          ),
        );
        scheduledCount++;
      }
    }

    if (records.isNotEmpty) {
      await database.batch((b) {
        b.insertAllOnConflictUpdate(database.scheduledReminders, records);
      });
    }

    return scheduledCount;
  }

  Future<void> snoozePrayer({
    required String prayerId,
    required String title,
    required String soundKey,
    Duration delay = const Duration(minutes: 10),
  }) async {
    await initialize();
    final trigger = DateTime.now().add(delay);
    final exactAllowed = await permissionService.isExactAlarmAllowed();
    final id = deterministicId('snooze::$prayerId');
    await _scheduleSingle(
      id: id,
      title: '$title (Snoozed)',
      body: 'Gentle reminder to begin your prayer time.',
      trigger: trigger,
      scheduleMode: exactAllowed
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
      payload: NotificationTapAction(
        route: '/prayer',
        sourceType: 'prayer',
        sourceId: prayerId,
      ).encodePayload(),
      details: _buildDetails(
        category: 'prayers',
        channelName: 'Prayer Reminders',
        channelDescription: 'Scheduled daily and weekly prayer reminders',
        soundKey: soundKey,
        includePrayerActions: true,
      ),
    );
  }

  Future<void> sendTestNotification({String soundKey = 'gentle_chime'}) async {
    await initialize();
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    final chime = QavahChimeCatalog.byKey(soundKey);
    await _plugin.show(
      id: deterministicId('test_notification'),
      title: 'Qavah reminder test',
      body: 'Notifications are active with ${chime.label}.',
      notificationDetails: _buildDetails(
        category: 'prayers',
        channelName: 'Prayer Reminders',
        channelDescription: 'Scheduled daily and weekly prayer reminders',
        soundKey: chime.key,
      ),
      payload: const NotificationTapAction(
        route: '/notifications',
        sourceType: 'prayer',
        sourceId: 'test',
      ).encodePayload(),
    );
  }

  Future<void> cancelAll() async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        await _plugin.cancelAll();
      } catch (_) {}
    }
    await database.delete(database.scheduledReminders).go();
  }

  Future<void> _scheduleSingle({
    required int id,
    required String title,
    required String body,
    required DateTime trigger,
    required AndroidScheduleMode scheduleMode,
    required String payload,
    required NotificationDetails details,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final tzTrigger = tz.TZDateTime.from(trigger, tz.local);
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: tzTrigger,
        notificationDetails: details,
        androidScheduleMode: scheduleMode,
        payload: payload,
      );
    } catch (_) {
      // Safe fallback when invoked outside Android runtime.
    }
  }

  static List<int> _parseReminderTimes(String rawJson) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is List) {
        return decoded.whereType<num>().map((n) => n.toInt()).toList();
      }
    } catch (_) {}
    return const [480, 1080];
  }

  void dispose() {
    unawaited(_tapController.close());
  }
}
