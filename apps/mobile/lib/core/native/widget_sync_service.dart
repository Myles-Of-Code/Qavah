import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';

/// Synchronizes the user's live prayer schedule into Android's SharedPreferences
/// snapshot and triggers Jetpack Glance (`QavahPrayerWidget`) updates.
///
/// Clears the snapshot immediately on sign-out so zero personal data appears
/// on the home screen when signed out.
class WidgetSyncService {
  static const _channel = MethodChannel('com.coretech.qavah/widget');

  /// Builds the deterministic JSON snapshot consumed by `WidgetSnapshotParser.kt`.
  static String buildSnapshotJson({
    required bool isSignedIn,
    required List<Prayer> prayers,
    required List<PrayerException> exceptions,
    required List<PrayerCompletion> completions,
    required DateTime now,
  }) {
    if (!isSignedIn) {
      return jsonEncode({'isSignedIn': false});
    }

    final todayIso = PrayerScheduleEngine.formatDateIso(now);
    final completedTodayIds = completions
        .where((c) => c.dateIso == todayIso)
        .map((c) => c.prayerId)
        .toSet();
    final completedKeys = completions
        .map((c) => '${c.prayerId}::${c.dateIso}')
        .toSet();

    final prayerSpecs = prayers.map(PrayerRepository.toSpec).toList();
    final exceptionSpecs = exceptions
        .map(PrayerRepository.toExceptionSpec)
        .toList();

    final nextPrayer = PrayerScheduleEngine.findNextPrayer(
      now: now,
      prayers: prayerSpecs,
      exceptions: exceptionSpecs,
      completedKeys: completedKeys,
    );

    final todayOccurrences = PrayerScheduleEngine.occurrencesForDate(
      date: now,
      prayers: prayerSpecs,
      exceptions: exceptionSpecs,
      completedPrayerIdsOnDate: completedTodayIds,
    );

    final slots = todayOccurrences.take(3).map((occ) {
      final status = occ.isCompleted
          ? 'completed'
          : (nextPrayer != null &&
                    nextPrayer.prayerId == occ.prayerId &&
                    nextPrayer.dateIso == occ.dateIso
                ? 'next'
                : 'upcoming');
      final shortLabel = occ.title.trim().split(RegExp(r'\s+')).first;
      final h = (occ.timeOfDayMinutes ~/ 60).toString().padLeft(2, '0');
      final m = (occ.timeOfDayMinutes % 60).toString().padLeft(2, '0');
      return {'label': shortLabel, 'timeLabel': '$h:$m', 'status': status};
    }).toList();

    return jsonEncode({
      'isSignedIn': true,
      'nextTitle': nextPrayer?.title ?? '',
      'nextTimeLabel': nextPrayer == null
          ? ''
          : PrayerScheduleEngine.formatMinutesOfDay(
              nextPrayer.timeOfDayMinutes,
            ),
      'nextTriggerEpochMs': nextPrayer?.scheduledAt.millisecondsSinceEpoch,
      'slots': slots,
    });
  }

  Future<void> pushSnapshot({
    required bool isSignedIn,
    required List<Prayer> prayers,
    required List<PrayerException> exceptions,
    required List<PrayerCompletion> completions,
    DateTime? now,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      if (!isSignedIn) {
        await _channel.invokeMethod<bool>('clearSnapshot');
        return;
      }
      final json = buildSnapshotJson(
        isSignedIn: true,
        prayers: prayers,
        exceptions: exceptions,
        completions: completions,
        now: now ?? DateTime.now(),
      );
      await _channel.invokeMethod<bool>('updateSnapshot', {'json': json});
    } catch (_) {
      // Safe no-op in unit tests / unsupported hosts.
    }
  }

  Future<void> clearSnapshot() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _channel.invokeMethod<bool>('clearSnapshot');
    } catch (_) {}
  }
}
