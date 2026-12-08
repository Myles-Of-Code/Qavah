import 'package:qavah_core/src/domain/prayer_schedule_engine.dart';

/// Curated fasting theme template using verified KJV references.
class FastingThemeTemplate {
  const FastingThemeTemplate({
    required this.key,
    required this.name,
    required this.summary,
    required this.dailyScriptures,
    required this.prayerFocuses,
  });

  final String key;
  final String name;
  final String summary;
  final List<String> dailyScriptures;
  final List<String> prayerFocuses;
}

/// Generated day entry for a fasting plan.
class GeneratedFastingDay {
  const GeneratedFastingDay({
    required this.dateIso,
    required this.dayNumber,
    required this.focusTitle,
    required this.scriptureRef,
    required this.prayerPoints,
  });

  final String dateIso;
  final int dayNumber;
  final String focusTitle;
  final String scriptureRef;
  final String prayerPoints;
}

/// Result of auditing a fasting plan date-range change before applying it.
class FastingDateEditImpact {
  const FastingDateEditImpact({
    required this.droppedDateIsos,
    required this.droppedDatesWithUserNotes,
    required this.preservedDateIsos,
  });

  final List<String> droppedDateIsos;
  final List<String> droppedDatesWithUserNotes;
  final List<String> preservedDateIsos;

  bool get requiresDestructiveWarning =>
      droppedDateIsos.isNotEmpty && droppedDatesWithUserNotes.isNotEmpty;
}

/// Pure-Dart fasting plan generator, progress calculator, and safe-edit guard.
abstract final class FastingPlanEngine {
  static const List<FastingThemeTemplate> curatedThemes = [
    FastingThemeTemplate(
      key: 'clarity_wisdom',
      name: 'Clarity & Wisdom',
      summary: 'Seeking discernment, patience, and quiet direction from God.',
      dailyScriptures: [
        'James 1:5',
        'Proverbs 3:5-6',
        'Isaiah 40:31',
        'Psalm 119:105',
        'Isaiah 30:15',
        'Psalm 25:4-5',
        'Colossians 1:9',
      ],
      prayerFocuses: [
        'Ask plainly for wisdom in decisions ahead.',
        'Surrender personal assumptions and trust God’s path.',
        'Wait upon the Lord for renewed strength.',
        'Pray for clarity through daily Scripture meditation.',
        'Rest in quietness and confidence rather than hurry.',
        'Ask God to guide every step and conversation.',
        'Pray for spiritual understanding and steady discernment.',
      ],
    ),
    FastingThemeTemplate(
      key: 'renewal_strength',
      name: 'Spiritual Renewal',
      summary:
          'Returning to stillness, repentance, and deeper intimacy with Christ.',
      dailyScriptures: [
        'Psalm 51:10',
        'Isaiah 40:31',
        'John 15:5',
        'Psalm 23:1-3',
        'Lamentations 3:22-23',
        'Matthew 11:28',
        'Psalm 62:5-6',
      ],
      prayerFocuses: [
        'Pray for a clean heart and renewed spirit.',
        'Wait expectantly on the Lord for inner strength.',
        'Abide deeply in Christ throughout the day.',
        'Let the Shepherd restore your soul in quietness.',
        'Receive God’s fresh mercies this morning.',
        'Lay down weariness and receive Christ’s rest.',
        'Anchor your soul in God alone.',
      ],
    ),
    FastingThemeTemplate(
      key: 'intercession_family',
      name: 'Family & Intercession',
      summary:
          'Standing in faithful prayer for loved ones, peace, and protection.',
      dailyScriptures: [
        'Psalm 91:1-2',
        'Philippians 4:6-7',
        'Numbers 6:24-26',
        'Psalm 121:1-2',
        'Romans 12:12',
        'Isaiah 26:3',
        'Ephesians 3:16-17',
      ],
      prayerFocuses: [
        'Pray for shelter and peace over your household.',
        'Lift each family member by name with thanksgiving.',
        'Speak the Lord’s blessing and keeping over loved ones.',
        'Look to the Lord as the faithful helper of your family.',
        'Persevere in patient, hopeful intercession.',
        'Pray for steadfast peace in every home.',
        'Ask for Christ to strengthen hearts through faith.',
      ],
    ),
    FastingThemeTemplate(
      key: 'gratitude_humility',
      name: 'Gratitude & Humility',
      summary: 'Practicing thanksgiving, simplicity, and contentment.',
      dailyScriptures: [
        '1 Thessalonians 5:16-18',
        'Psalm 103:1-3',
        'Psalm 28:7',
        'Philippians 4:11-13',
        'Psalm 34:1-3',
        'Micah 6:8',
        'Psalm 136:1',
      ],
      prayerFocuses: [
        'Name three specific mercies with gratitude today.',
        'Bless the Lord and remember His faithfulness.',
        'Rejoice in the Lord as your strength and shield.',
        'Pray for quiet contentment in every season.',
        'Praise God in ordinary moments.',
        'Walk humbly, love mercy, and act justly.',
        'Give thanks for His enduring mercy.',
      ],
    ),
  ];

  static FastingThemeTemplate? themeByKey(String? key) {
    if (key == null) return null;
    for (final t in curatedThemes) {
      if (t.key == key) return t;
    }
    return null;
  }

  /// Generates inclusive daily rows between [startDateIso] and [endDateIso].
  static List<GeneratedFastingDay> generateDays({
    required String startDateIso,
    required String endDateIso,
    String? themeKey,
  }) {
    final start = PrayerScheduleEngine.parseDateIso(startDateIso);
    final end = PrayerScheduleEngine.parseDateIso(endDateIso);
    if (start == null || end == null || end.isBefore(start)) {
      return const [];
    }

    final theme = themeByKey(themeKey);
    final totalDays = end.difference(start).inDays + 1;
    final days = <GeneratedFastingDay>[];

    for (var i = 0; i < totalDays; i++) {
      final date = start.add(Duration(days: i));
      final dateIso = PrayerScheduleEngine.formatDateIso(date);
      final scripture = theme != null
          ? theme.dailyScriptures[i % theme.dailyScriptures.length]
          : 'Isaiah 40:31';
      final prayerFocus = theme != null
          ? theme.prayerFocuses[i % theme.prayerFocuses.length]
          : 'Spend quiet time in prayer and Scripture meditation.';
      days.add(
        GeneratedFastingDay(
          dateIso: dateIso,
          dayNumber: i + 1,
          focusTitle: theme?.name ?? 'Day ${i + 1} Focus',
          scriptureRef: scripture,
          prayerPoints: prayerFocus,
        ),
      );
    }

    return days;
  }

  /// Evaluates which existing fasting days would be dropped when editing dates,
  /// flagging days containing user notes or completion check-ins.
  static FastingDateEditImpact analyzeDateRangeEdit({
    required String newStartDateIso,
    required String newEndDateIso,
    required List<({String dateIso, bool hasUserData})> existingDays,
  }) {
    final newStart = PrayerScheduleEngine.parseDateIso(newStartDateIso);
    final newEnd = PrayerScheduleEngine.parseDateIso(newEndDateIso);
    if (newStart == null || newEnd == null) {
      return const FastingDateEditImpact(
        droppedDateIsos: [],
        droppedDatesWithUserNotes: [],
        preservedDateIsos: [],
      );
    }

    final dropped = <String>[];
    final droppedWithData = <String>[];
    final preserved = <String>[];

    for (final day in existingDays) {
      final d = PrayerScheduleEngine.parseDateIso(day.dateIso);
      if (d == null) continue;
      final inRange = !d.isBefore(newStart) && !d.isAfter(newEnd);
      if (inRange) {
        preserved.add(day.dateIso);
      } else {
        dropped.add(day.dateIso);
        if (day.hasUserData) {
          droppedWithData.add(day.dateIso);
        }
      }
    }

    return FastingDateEditImpact(
      droppedDateIsos: dropped,
      droppedDatesWithUserNotes: droppedWithData,
      preservedDateIsos: preserved,
    );
  }

  /// Returns whether a plan is active on [date].
  static bool isActiveOnDate({
    required String startDateIso,
    required String endDateIso,
    required DateTime date,
  }) {
    final start = PrayerScheduleEngine.parseDateIso(startDateIso);
    final end = PrayerScheduleEngine.parseDateIso(endDateIso);
    if (start == null || end == null) return false;
    final dayOnly = DateTime(date.year, date.month, date.day);
    return !dayOnly.isBefore(start) && !dayOnly.isAfter(end);
  }

  /// Computes 1-based current day index and total days for an active fast.
  static ({int currentDay, int totalDays, double progress}) computeProgress({
    required String startDateIso,
    required String endDateIso,
    required DateTime today,
  }) {
    final start = PrayerScheduleEngine.parseDateIso(startDateIso);
    final end = PrayerScheduleEngine.parseDateIso(endDateIso);
    if (start == null || end == null || end.isBefore(start)) {
      return (currentDay: 0, totalDays: 0, progress: 0.0);
    }
    final total = end.difference(start).inDays + 1;
    final dayOnly = DateTime(today.year, today.month, today.day);
    final elapsed = dayOnly.difference(start).inDays + 1;
    final clampedDay = elapsed.clamp(0, total);
    final progress = total == 0 ? 0.0 : (clampedDay / total).clamp(0.0, 1.0);
    return (currentDay: clampedDay, totalDays: total, progress: progress);
  }
}
