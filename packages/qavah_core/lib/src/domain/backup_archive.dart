import 'dart:convert';

/// Versioned personal data backup archive used for real JSON Export and
/// validated Import/Restore (never fabricates data or ignores schema mismatches).
class QavahBackupArchive {
  const QavahBackupArchive({
    required this.schemaVersion,
    required this.exportedAtIso,
    required this.appVersion,
    required this.prayers,
    required this.prayerCompletions,
    required this.fastingPlans,
    required this.fastingDays,
    required this.calendarEvents,
    required this.journalEntries,
    required this.savedScriptures,
    required this.meditations,
    required this.moodEntries,
  });

  static const int currentSchemaVersion = 1;

  final int schemaVersion;
  final String exportedAtIso;
  final String appVersion;
  final List<Map<String, Object?>> prayers;
  final List<Map<String, Object?>> prayerCompletions;
  final List<Map<String, Object?>> fastingPlans;
  final List<Map<String, Object?>> fastingDays;
  final List<Map<String, Object?>> calendarEvents;
  final List<Map<String, Object?>> journalEntries;
  final List<Map<String, Object?>> savedScriptures;
  final List<Map<String, Object?>> meditations;
  final List<Map<String, Object?>> moodEntries;

  String toPrettyJson() {
    return const JsonEncoder.withIndent('  ').convert(<String, Object?>{
      'format': 'qavah_personal_backup',
      'schemaVersion': schemaVersion,
      'exportedAtIso': exportedAtIso,
      'appVersion': appVersion,
      'data': <String, Object?>{
        'prayers': prayers,
        'prayerCompletions': prayerCompletions,
        'fastingPlans': fastingPlans,
        'fastingDays': fastingDays,
        'calendarEvents': calendarEvents,
        'journalEntries': journalEntries,
        'savedScriptures': savedScriptures,
        'meditations': meditations,
        'moodEntries': moodEntries,
      },
    });
  }

  static QavahBackupArchive parseJson(String rawJson) {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Backup file must be a JSON object.');
    }
    if (decoded['format'] != 'qavah_personal_backup') {
      throw const FormatException('Unrecognized backup format.');
    }
    final version = decoded['schemaVersion'];
    if (version is! int || version < 1 || version > currentSchemaVersion) {
      throw FormatException('Unsupported backup schema version: $version');
    }
    final data = decoded['data'];
    if (data is! Map<String, dynamic>) {
      throw const FormatException(
        'Backup archive is missing its data section.',
      );
    }

    List<Map<String, Object?>> readList(String key) {
      final raw = data[key];
      if (raw == null) return const [];
      if (raw is! List) {
        throw FormatException('Expected list for "$key".');
      }
      return raw
          .whereType<Map<dynamic, dynamic>>()
          .map(
            (m) => m.map<String, Object?>((k, v) => MapEntry(k.toString(), v)),
          )
          .toList(growable: false);
    }

    return QavahBackupArchive(
      schemaVersion: version,
      exportedAtIso: (decoded['exportedAtIso'] ?? '').toString(),
      appVersion: (decoded['appVersion'] ?? '').toString(),
      prayers: readList('prayers'),
      prayerCompletions: readList('prayerCompletions'),
      fastingPlans: readList('fastingPlans'),
      fastingDays: readList('fastingDays'),
      calendarEvents: readList('calendarEvents'),
      journalEntries: readList('journalEntries'),
      savedScriptures: readList('savedScriptures'),
      meditations: readList('meditations'),
      moodEntries: readList('moodEntries'),
    );
  }
}
