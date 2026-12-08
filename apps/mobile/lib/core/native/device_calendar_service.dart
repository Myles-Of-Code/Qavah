import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';

@immutable
class AndroidCalendarInfo {
  const AndroidCalendarInfo({
    required this.id,
    required this.name,
    required this.accountName,
    required this.isPrimary,
  });

  final String id;
  final String name;
  final String accountName;
  final bool isPrimary;
}

/// Abstract platform boundary for Android `CalendarContract` read/write/delete
/// so deduplication & disable-sync policies are 100% unit-testable.
abstract interface class DeviceCalendarPlatform {
  Future<List<AndroidCalendarInfo>> listWritableCalendars();
  Future<String?> upsertEvent({
    required String calendarId,
    String? existingEventId,
    required String title,
    required String description,
    required int startEpochMs,
    required int endEpochMs,
    required bool allDay,
  });
  Future<bool> deleteEvent(String eventId);
}

class MethodChannelDeviceCalendarPlatform implements DeviceCalendarPlatform {
  static const _channel = MethodChannel('com.coretech.qavah/device_calendar');

  @override
  Future<List<AndroidCalendarInfo>> listWritableCalendars() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return const [];
    }
    try {
      final raw = await _channel.invokeListMethod<dynamic>('listCalendars');
      if (raw == null) return const [];
      return raw
          .whereType<Map<dynamic, dynamic>>()
          .map((m) {
            return AndroidCalendarInfo(
              id: (m['id'] ?? '').toString(),
              name: (m['name'] ?? 'Device Calendar').toString(),
              accountName: (m['accountName'] ?? '').toString(),
              isPrimary: m['isPrimary'] == true,
            );
          })
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<String?> upsertEvent({
    required String calendarId,
    String? existingEventId,
    required String title,
    required String description,
    required int startEpochMs,
    required int endEpochMs,
    required bool allDay,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return null;
    try {
      return await _channel.invokeMethod<String>('upsertEvent', {
        'calendarId': calendarId,
        'existingEventId': existingEventId,
        'title': title,
        'description': description,
        'startEpochMs': startEpochMs,
        'endEpochMs': endEpochMs,
        'allDay': allDay,
      });
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> deleteEvent(String eventId) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return false;
    try {
      return (await _channel.invokeMethod<bool>('deleteEvent', {
            'eventId': eventId,
          })) ??
          false;
    } catch (_) {
      return false;
    }
  }
}

/// Manages one-way/managed sync of Qavah personal calendar events and active
/// fasting plans to a chosen Android Device Calendar with `ExternalCalendarLinks`
/// deduplication and explicit Keep vs Remove policy when disabling sync.
class DeviceCalendarService {
  DeviceCalendarService({
    required this.database,
    DeviceCalendarPlatform? platform,
  }) : _platform = platform ?? MethodChannelDeviceCalendarPlatform();

  static const String providerKey = 'device';

  final QavahDatabase database;
  final DeviceCalendarPlatform _platform;

  Future<List<AndroidCalendarInfo>> listWritableCalendars() =>
      _platform.listWritableCalendars();

  /// Syncs Qavah calendar events and fasting plans to [calendarId] without
  /// creating duplicates (updating previously linked IDs in place).
  Future<int> syncToDeviceCalendar({
    required String userId,
    required String calendarId,
    required List<CalendarEvent> events,
    required List<FastingPlan> fastingPlans,
  }) async {
    final prefix = '$userId::';
    final existingLinks =
        await (database.select(database.externalCalendarLinks)..where(
              (t) =>
                  t.provider.equals(providerKey) &
                  t.qavahEventId.like('$prefix%'),
            ))
            .get();
    final linkByKey = <String, ExternalCalendarLink>{
      for (final l in existingLinks) l.qavahEventId: l,
    };

    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    var synced = 0;

    for (final ev in events) {
      final date = PrayerScheduleEngine.parseDateIso(ev.dateIso);
      if (date == null) continue;

      final isAllDay = ev.startMinutes == null;
      final start = isAllDay
          ? DateTime(date.year, date.month, date.day)
          : DateTime(
              date.year,
              date.month,
              date.day,
              ev.startMinutes! ~/ 60,
              ev.startMinutes! % 60,
            );
      final end = isAllDay
          ? start.add(const Duration(days: 1))
          : start.add(Duration(minutes: ev.durationMinutes ?? 45));

      final key = '${prefix}event::${ev.id}';
      final existing = linkByKey[key];
      final externalId = await _platform.upsertEvent(
        calendarId: calendarId,
        existingEventId: existing?.externalEventId,
        title: 'Qavah: ${ev.title}',
        description: ev.notes.isNotEmpty ? ev.notes : ev.category,
        startEpochMs: start.millisecondsSinceEpoch,
        endEpochMs: end.millisecondsSinceEpoch,
        allDay: isAllDay,
      );
      if (externalId == null) continue;

      await database
          .into(database.externalCalendarLinks)
          .insertOnConflictUpdate(
            ExternalCalendarLinksCompanion(
              id: Value(existing?.id ?? '${providerKey}_event_${ev.id}'),
              qavahEventId: Value(key),
              provider: const Value(providerKey),
              externalCalendarId: Value(calendarId),
              externalEventId: Value(externalId),
              lastSyncedAt: Value(nowMs),
            ),
          );
      synced++;
    }

    for (final fast in fastingPlans) {
      final start = PrayerScheduleEngine.parseDateIso(fast.startDateIso);
      final end = PrayerScheduleEngine.parseDateIso(fast.endDateIso);
      if (start == null || end == null) continue;

      final key = '${prefix}fasting::${fast.id}';
      final existing = linkByKey[key];
      final externalId = await _platform.upsertEvent(
        calendarId: calendarId,
        existingEventId: existing?.externalEventId,
        title: 'Qavah Fast: ${fast.title}',
        description: '${fast.fastingType}. ${fast.notes}'.trim(),
        startEpochMs: start.millisecondsSinceEpoch,
        endEpochMs: end.add(const Duration(days: 1)).millisecondsSinceEpoch,
        allDay: true,
      );
      if (externalId == null) continue;

      await database
          .into(database.externalCalendarLinks)
          .insertOnConflictUpdate(
            ExternalCalendarLinksCompanion(
              id: Value(existing?.id ?? '${providerKey}_fast_${fast.id}'),
              qavahEventId: Value(key),
              provider: const Value(providerKey),
              externalCalendarId: Value(calendarId),
              externalEventId: Value(externalId),
              lastSyncedAt: Value(nowMs),
            ),
          );
      synced++;
    }

    return synced;
  }

  /// Disables Android Device Calendar sync with explicit user policy:
  /// - `removeCreatedEvents == true`: deletes every Qavah-created event on the
  ///   device calendar and removes all link rows.
  /// - `removeCreatedEvents == false`: leaves existing calendar entries intact
  ///   on the device and clears local sync links so future edits don't overwrite them.
  Future<int> disableSync({
    required String userId,
    required bool removeCreatedEvents,
  }) async {
    final prefix = '$userId::';
    final links =
        await (database.select(database.externalCalendarLinks)..where(
              (t) =>
                  t.provider.equals(providerKey) &
                  t.qavahEventId.like('$prefix%'),
            ))
            .get();

    var removedCount = 0;
    if (removeCreatedEvents) {
      for (final link in links) {
        final deleted = await _platform.deleteEvent(link.externalEventId);
        if (deleted) removedCount++;
      }
    }

    await (database.delete(database.externalCalendarLinks)..where(
          (t) =>
              t.provider.equals(providerKey) & t.qavahEventId.like('$prefix%'),
        ))
        .go();

    return removedCount;
  }
}
