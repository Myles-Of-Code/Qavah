import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';

/// Real personal data export & validated JSON import/restore service backed by
/// Drift SQLite and `QavahBackupArchive`.
class PersonalDataService {
  PersonalDataService({required this.database});

  final QavahDatabase database;

  Future<QavahBackupArchive> buildBackupArchive({
    required String userId,
    required String appVersion,
  }) async {
    final prayers = await (database.select(
      database.prayers,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final completions = await (database.select(
      database.prayerCompletions,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final fasts = await (database.select(
      database.fastingPlans,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final fastDays = await (database.select(
      database.fastingDays,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final events = await (database.select(
      database.calendarEvents,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final journals = await (database.select(
      database.journalEntries,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final saved = await (database.select(
      database.savedScriptures,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final meditations = await (database.select(
      database.meditations,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();
    final moods = await (database.select(
      database.moodEntries,
    )..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())).get();

    return QavahBackupArchive(
      schemaVersion: QavahBackupArchive.currentSchemaVersion,
      exportedAtIso: DateTime.now().toUtc().toIso8601String(),
      appVersion: appVersion,
      prayers: prayers.map((e) => e.toJson()).toList(growable: false),
      prayerCompletions: completions
          .map((e) => e.toJson())
          .toList(growable: false),
      fastingPlans: fasts.map((e) => e.toJson()).toList(growable: false),
      fastingDays: fastDays.map((e) => e.toJson()).toList(growable: false),
      calendarEvents: events.map((e) => e.toJson()).toList(growable: false),
      journalEntries: journals.map((e) => e.toJson()).toList(growable: false),
      savedScriptures: saved.map((e) => e.toJson()).toList(growable: false),
      meditations: meditations.map((e) => e.toJson()).toList(growable: false),
      moodEntries: moods.map((e) => e.toJson()).toList(growable: false),
    );
  }

  /// Writes a timestamped `.json` export file into the application temporary
  /// directory ready for native OS sharing (`share_plus`).
  Future<File> writeExportFile({
    required String userId,
    required String appVersion,
  }) async {
    final archive = await buildBackupArchive(
      userId: userId,
      appVersion: appVersion,
    );
    final dir = await getTemporaryDirectory();
    final stamp = PrayerScheduleEngine.formatDateIso(DateTime.now());
    final file = File(p.join(dir.path, 'qavah_backup_$stamp.json'));
    await file.writeAsString(archive.toPrettyJson(), flush: true);
    return file;
  }

  /// Imports a validated JSON backup archive idempotently (`insertOnConflictUpdate`)
  /// scoped to [userId], returning the number of restored records.
  Future<int> importFromJson({
    required String userId,
    required String rawJson,
  }) async {
    final archive = QavahBackupArchive.parseJson(rawJson);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    var restored = 0;

    await database.transaction(() async {
      for (final m in archive.prayers) {
        final id = (m['id'] ?? '').toString();
        final title = (m['title'] ?? '').toString();
        if (id.isEmpty || title.isEmpty) continue;
        await database
            .into(database.prayers)
            .insertOnConflictUpdate(
              PrayersCompanion(
                id: Value(id),
                userId: Value(userId),
                createdAt: Value((m['createdAt'] as int?) ?? now),
                updatedAt: Value((m['updatedAt'] as int?) ?? now),
                title: Value(title),
                description: Value((m['description'] ?? '').toString()),
                timeOfDayMinutes: Value((m['timeOfDayMinutes'] as int?) ?? 480),
                recurrenceRule: Value(
                  (m['recurrenceRule'] ?? 'daily').toString(),
                ),
                recurrenceEndDateIso: Value(
                  m['recurrenceEndDateIso']?.toString(),
                ),
                reminderMinutesBefore: Value(
                  (m['reminderMinutesBefore'] as int?) ?? 10,
                ),
                soundKey: Value((m['soundKey'] ?? 'gentle_chime').toString()),
                reminderEnabled: Value((m['reminderEnabled'] as bool?) ?? true),
                deletedAt: const Value(null),
              ),
            );
        restored++;
      }

      for (final m in archive.journalEntries) {
        final id = (m['id'] ?? '').toString();
        final title = (m['title'] ?? '').toString();
        if (id.isEmpty || title.isEmpty) continue;
        await database
            .into(database.journalEntries)
            .insertOnConflictUpdate(
              JournalEntriesCompanion(
                id: Value(id),
                userId: Value(userId),
                createdAt: Value((m['createdAt'] as int?) ?? now),
                updatedAt: Value((m['updatedAt'] as int?) ?? now),
                title: Value(title),
                body: Value((m['body'] ?? '').toString()),
                entryDateIso: Value(
                  (m['entryDateIso'] ??
                          PrayerScheduleEngine.formatDateIso(DateTime.now()))
                      .toString(),
                ),
                linkedPrayerId: Value(m['linkedPrayerId']?.toString()),
                linkedFastingPlanId: Value(
                  m['linkedFastingPlanId']?.toString(),
                ),
                linkedScriptureRef: Value(m['linkedScriptureRef']?.toString()),
                deletedAt: const Value(null),
              ),
            );
        restored++;
      }

      for (final m in archive.savedScriptures) {
        final id = (m['id'] ?? '').toString();
        if (id.isEmpty) continue;
        await database
            .into(database.savedScriptures)
            .insertOnConflictUpdate(
              SavedScripturesCompanion(
                id: Value(id),
                userId: Value(userId),
                createdAt: Value((m['createdAt'] as int?) ?? now),
                updatedAt: Value((m['updatedAt'] as int?) ?? now),
                translation: Value((m['translation'] ?? 'KJV').toString()),
                bookId: Value((m['bookId'] as int?) ?? 1),
                chapter: Value((m['chapter'] as int?) ?? 1),
                verseStart: Value((m['verseStart'] as int?) ?? 1),
                verseEnd: Value((m['verseEnd'] as int?) ?? 1),
                kind: Value((m['kind'] ?? 'bookmark').toString()),
                noteText: Value((m['noteText'] ?? '').toString()),
                strongsId: Value(m['strongsId']?.toString()),
                deletedAt: const Value(null),
              ),
            );
        restored++;
      }

      for (final m in archive.fastingPlans) {
        final id = (m['id'] ?? '').toString();
        final title = (m['title'] ?? '').toString();
        if (id.isEmpty || title.isEmpty) continue;
        await database
            .into(database.fastingPlans)
            .insertOnConflictUpdate(
              FastingPlansCompanion(
                id: Value(id),
                userId: Value(userId),
                createdAt: Value((m['createdAt'] as int?) ?? now),
                updatedAt: Value((m['updatedAt'] as int?) ?? now),
                title: Value(title),
                fastingType: Value(
                  (m['fastingType'] ?? 'Daniel Fast').toString(),
                ),
                themeKey: Value(m['themeKey']?.toString()),
                startDateIso: Value((m['startDateIso'] ?? '').toString()),
                endDateIso: Value((m['endDateIso'] ?? '').toString()),
                reminderTimesJson: Value(
                  (m['reminderTimesJson'] ?? '[]').toString(),
                ),
                notes: Value((m['notes'] ?? '').toString()),
                deletedAt: const Value(null),
              ),
            );
        restored++;
      }
    });

    return restored;
  }
}
