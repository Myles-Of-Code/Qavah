import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';

/// Abstract Google Calendar REST v3 transport for deterministic unit testing.
abstract interface class GoogleCalendarApiClient {
  Future<String?> requestAccessToken();
  Future<String?> upsertPrimaryEvent({
    required String accessToken,
    String? existingEventId,
    required String summary,
    required String description,
    required DateTime start,
    required DateTime end,
    required bool allDay,
  });
  Future<bool> deletePrimaryEvent({
    required String accessToken,
    required String eventId,
  });
}

class HttpGoogleCalendarApiClient implements GoogleCalendarApiClient {
  HttpGoogleCalendarApiClient({http.Client? client})
    : _client = client ?? http.Client();

  static const String calendarEventsScope =
      'https://www.googleapis.com/auth/calendar.events';
  static const String _baseUrl =
      'https://www.googleapis.com/calendar/v3/calendars/primary/events';

  final http.Client _client;
  bool _googleInitialized = false;

  @override
  Future<String?> requestAccessToken() async {
    try {
      if (!_googleInitialized) {
        await GoogleSignIn.instance.initialize();
        _googleInitialized = true;
      }
      final existing = await GoogleSignIn.instance.authorizationClient
          .authorizationForScopes(const [calendarEventsScope]);
      if (existing != null && existing.accessToken.isNotEmpty) {
        return existing.accessToken;
      }
      final granted = await GoogleSignIn.instance.authorizationClient
          .authorizeScopes(const [calendarEventsScope]);
      return granted.accessToken.isEmpty ? null : granted.accessToken;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String?> upsertPrimaryEvent({
    required String accessToken,
    String? existingEventId,
    required String summary,
    required String description,
    required DateTime start,
    required DateTime end,
    required bool allDay,
  }) async {
    final headers = {
      'Authorization': 'Bearer $accessToken',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      'summary': summary,
      'description': description,
      'start': allDay
          ? {'date': PrayerScheduleEngine.formatDateIso(start)}
          : {'dateTime': start.toUtc().toIso8601String()},
      'end': allDay
          ? {'date': PrayerScheduleEngine.formatDateIso(end)}
          : {'dateTime': end.toUtc().toIso8601String()},
    });

    if (existingEventId != null && existingEventId.isNotEmpty) {
      final patchUri = Uri.parse('$_baseUrl/$existingEventId');
      final patchRes = await _client.patch(
        patchUri,
        headers: headers,
        body: body,
      );
      if (patchRes.statusCode >= 200 && patchRes.statusCode < 300) {
        return existingEventId;
      }
    }

    final postRes = await _client.post(
      Uri.parse(_baseUrl),
      headers: headers,
      body: body,
    );
    if (postRes.statusCode >= 200 && postRes.statusCode < 300) {
      final decoded = jsonDecode(postRes.body) as Map<String, dynamic>;
      return decoded['id']?.toString();
    }
    return null;
  }

  @override
  Future<bool> deletePrimaryEvent({
    required String accessToken,
    required String eventId,
  }) async {
    final res = await _client.delete(
      Uri.parse('$_baseUrl/$eventId'),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
    return res.statusCode == 204 ||
        res.statusCode == 200 ||
        res.statusCode == 404 ||
        res.statusCode == 410;
  }
}

/// Manages incremental OAuth Google Calendar sync using Drift
/// `ExternalCalendarLinks` (`provider = 'google'`) for zero-duplicate updates
/// and an explicit Keep vs Remove policy when disabling sync.
class GoogleCalendarService {
  GoogleCalendarService({
    required this.database,
    GoogleCalendarApiClient? apiClient,
  }) : _api = apiClient ?? HttpGoogleCalendarApiClient();

  static const String providerKey = 'google';

  final QavahDatabase database;
  final GoogleCalendarApiClient _api;

  Future<String?> authorizeAndGetToken() => _api.requestAccessToken();

  Future<int> syncEventsAndFasts({
    required String userId,
    required String accessToken,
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
    final linkByKey = {for (final l in existingLinks) l.qavahEventId: l};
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
      final externalId = await _api.upsertPrimaryEvent(
        accessToken: accessToken,
        existingEventId: existing?.externalEventId,
        summary: 'Qavah: ${ev.title}',
        description: ev.notes.isNotEmpty ? ev.notes : ev.category,
        start: start,
        end: end,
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
              externalCalendarId: const Value('primary'),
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
      final externalId = await _api.upsertPrimaryEvent(
        accessToken: accessToken,
        existingEventId: existing?.externalEventId,
        summary: 'Qavah Fast: ${fast.title}',
        description: '${fast.fastingType}. ${fast.notes}'.trim(),
        start: start,
        end: end.add(const Duration(days: 1)),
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
              externalCalendarId: const Value('primary'),
              externalEventId: Value(externalId),
              lastSyncedAt: Value(nowMs),
            ),
          );
      synced++;
    }

    return synced;
  }

  Future<int> disableSync({
    required String userId,
    required bool removeCreatedEvents,
    String? accessToken,
  }) async {
    final prefix = '$userId::';
    final links =
        await (database.select(database.externalCalendarLinks)..where(
              (t) =>
                  t.provider.equals(providerKey) &
                  t.qavahEventId.like('$prefix%'),
            ))
            .get();

    var removed = 0;
    if (removeCreatedEvents) {
      final token = accessToken ?? await _api.requestAccessToken();
      if (token != null) {
        for (final l in links) {
          final ok = await _api.deletePrimaryEvent(
            accessToken: token,
            eventId: l.externalEventId,
          );
          if (ok) removed++;
        }
      }
    }

    await (database.delete(database.externalCalendarLinks)..where(
          (t) =>
              t.provider.equals(providerKey) & t.qavahEventId.like('$prefix%'),
        ))
        .go();

    return removed;
  }
}
