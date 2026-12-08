/// Pure-Dart scheduling representation for a prayer session.
class PrayerScheduleSpec {
  const PrayerScheduleSpec({
    required this.id,
    required this.title,
    required this.timeOfDayMinutes,
    required this.recurrenceRule,
    this.recurrenceEndDateIso,
    this.createdDateIso,
  });

  final String id;
  final String title;
  final int timeOfDayMinutes;

  /// Supported recurrence rules:
  /// - `once` (only on [createdDateIso])
  /// - `daily`
  /// - `weekdays` (Mon–Fri)
  /// - `weekends` (Sat–Sun)
  /// - `weekly` (matches weekday of [createdDateIso], default Monday)
  /// - `days:1,3,5` (ISO weekdays 1=Mon..7=Sun)
  final String recurrenceRule;
  final String? recurrenceEndDateIso;
  final String? createdDateIso;
}

/// Single-date override or skip exception for a recurring prayer series.
class PrayerExceptionSpec {
  const PrayerExceptionSpec({
    required this.prayerId,
    required this.dateIso,
    this.isSkipped = false,
    this.overrideTimeMinutes,
    this.overrideTitle,
  });

  final String prayerId;
  final String dateIso;
  final bool isSkipped;
  final int? overrideTimeMinutes;
  final String? overrideTitle;
}

/// Resolved occurrence of a prayer on a specific calendar date.
class ScheduledPrayerOccurrence {
  const ScheduledPrayerOccurrence({
    required this.prayerId,
    required this.title,
    required this.dateIso,
    required this.timeOfDayMinutes,
    required this.scheduledAt,
    required this.isCompleted,
  });

  final String prayerId;
  final String title;
  final String dateIso;
  final int timeOfDayMinutes;
  final DateTime scheduledAt;
  final bool isCompleted;
}

/// Pure-Dart recurrence and next-prayer countdown engine.
abstract final class PrayerScheduleEngine {
  static String formatDateIso(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static DateTime? parseDateIso(String? iso) {
    if (iso == null || iso.length < 10) return null;
    final parts = iso.substring(0, 10).split('-');
    if (parts.length != 3) return null;
    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y == null || m == null || d == null) return null;
    return DateTime(y, m, d);
  }

  static String formatMinutesOfDay(int minutes) {
    final clamped = minutes.clamp(0, 1439);
    final h24 = clamped ~/ 60;
    final m = clamped % 60;
    final period = h24 >= 12 ? 'PM' : 'AM';
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    return '${h12.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')} $period';
  }

  static bool occursOnDate(
    PrayerScheduleSpec spec,
    DateTime date, {
    PrayerExceptionSpec? exception,
  }) {
    final dayOnly = DateTime(date.year, date.month, date.day);

    if (exception != null && exception.isSkipped) {
      return false;
    }

    final start = parseDateIso(spec.createdDateIso);
    if (start != null && dayOnly.isBefore(start)) {
      return false;
    }

    final end = parseDateIso(spec.recurrenceEndDateIso);
    if (end != null && dayOnly.isAfter(end)) {
      return false;
    }

    final rule = spec.recurrenceRule.trim().toLowerCase();
    if (rule == 'daily') return true;
    if (rule == 'weekdays') {
      return dayOnly.weekday >= DateTime.monday &&
          dayOnly.weekday <= DateTime.friday;
    }
    if (rule == 'weekends') {
      return dayOnly.weekday == DateTime.saturday ||
          dayOnly.weekday == DateTime.sunday;
    }
    if (rule == 'once') {
      return start == null || formatDateIso(start) == formatDateIso(dayOnly);
    }
    if (rule == 'weekly') {
      final anchorWeekday = start?.weekday ?? DateTime.monday;
      return dayOnly.weekday == anchorWeekday;
    }
    if (rule.startsWith('days:')) {
      final days = rule
          .substring(5)
          .split(',')
          .map((s) => int.tryParse(s.trim()))
          .whereType<int>()
          .toSet();
      return days.contains(dayOnly.weekday);
    }
    return true;
  }

  /// Resolves all prayer occurrences scheduled for [date], sorted chronologically.
  static List<ScheduledPrayerOccurrence> occurrencesForDate({
    required DateTime date,
    required List<PrayerScheduleSpec> prayers,
    required List<PrayerExceptionSpec> exceptions,
    required Set<String> completedPrayerIdsOnDate,
  }) {
    final dateIso = formatDateIso(date);
    final exceptionMap = <String, PrayerExceptionSpec>{
      for (final ex in exceptions)
        if (ex.dateIso == dateIso) ex.prayerId: ex,
    };

    final result = <ScheduledPrayerOccurrence>[];
    for (final prayer in prayers) {
      final ex = exceptionMap[prayer.id];
      if (!occursOnDate(prayer, date, exception: ex)) {
        continue;
      }
      final effectiveMinutes =
          ex?.overrideTimeMinutes ?? prayer.timeOfDayMinutes;
      final effectiveTitle = ex?.overrideTitle ?? prayer.title;
      final scheduledAt = DateTime(
        date.year,
        date.month,
        date.day,
        effectiveMinutes ~/ 60,
        effectiveMinutes % 60,
      );
      result.add(
        ScheduledPrayerOccurrence(
          prayerId: prayer.id,
          title: effectiveTitle,
          dateIso: dateIso,
          timeOfDayMinutes: effectiveMinutes,
          scheduledAt: scheduledAt,
          isCompleted: completedPrayerIdsOnDate.contains(prayer.id),
        ),
      );
    }

    result.sort((a, b) => a.timeOfDayMinutes.compareTo(b.timeOfDayMinutes));
    return result;
  }

  /// Finds the next incomplete prayer occurrence starting from [now], scanning up
  /// to [lookAheadDays] days ahead.
  static ScheduledPrayerOccurrence? findNextPrayer({
    required DateTime now,
    required List<PrayerScheduleSpec> prayers,
    required List<PrayerExceptionSpec> exceptions,
    required Set<String> completedKeys, // "$prayerId::$dateIso"
    int lookAheadDays = 14,
  }) {
    final today = DateTime(now.year, now.month, now.day);
    for (var offset = 0; offset <= lookAheadDays; offset++) {
      final candidateDay = today.add(Duration(days: offset));
      final dateIso = formatDateIso(candidateDay);
      final completedForDay = <String>{
        for (final p in prayers)
          if (completedKeys.contains('${p.id}::$dateIso')) p.id,
      };
      final occurrences = occurrencesForDate(
        date: candidateDay,
        prayers: prayers,
        exceptions: exceptions,
        completedPrayerIdsOnDate: completedForDay,
      );

      for (final occ in occurrences) {
        if (occ.isCompleted) continue;
        if (offset == 0 && occ.scheduledAt.isBefore(now)) {
          continue;
        }
        return occ;
      }
    }
    return null;
  }

  /// Computes consecutive completed days ending today (or yesterday if none
  /// completed yet today) — encouraging, zero guilt.
  static int computeStreakDays({
    required DateTime today,
    required Set<String> datesWithAnyCompletionIso,
  }) {
    var cursor = DateTime(today.year, today.month, today.day);
    if (!datesWithAnyCompletionIso.contains(formatDateIso(cursor))) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var streak = 0;
    while (datesWithAnyCompletionIso.contains(formatDateIso(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }
}
