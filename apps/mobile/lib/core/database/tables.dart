import 'package:drift/drift.dart';

/// Shared sync-tracking columns mixed into offline-first user tables.
mixin SyncColumns on Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  IntColumn get serverUpdatedAt => integer().nullable()();
  IntColumn get deletedAt => integer().nullable()();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending_upsert'))();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class UserProfiles extends Table with SyncColumns {
  TextColumn get displayName => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get dateOfBirthIso => text().nullable()();
}

class UserSettingsTable extends Table {
  TextColumn get userId => text()();
  TextColumn get themeMode => text().withDefault(const Constant('light'))();
  TextColumn get appLocale => text().withDefault(const Constant('en'))();
  TextColumn get defaultTranslation =>
      text().withDefault(const Constant('KJV'))();
  RealColumn get bibleFontSize => real().withDefault(const Constant(20.0))();
  RealColumn get bibleLineSpacing => real().withDefault(const Constant(1.6))();
  BoolColumn get showVerseNumbers =>
      boolean().withDefault(const Constant(true))();
  IntColumn get firstDayOfWeek =>
      integer().withDefault(const Constant(1))(); // 1=Mon, 7=Sun
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get hapticsEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get biometricJournalLock =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get journalCloudSyncOptIn =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get aiMoodConsentOptIn =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get googleCalendarSyncEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get deviceCalendarSyncEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {userId};
}

class Prayers extends Table with SyncColumns {
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get timeOfDayMinutes => integer()();
  TextColumn get recurrenceRule =>
      text().withDefault(const Constant('daily'))();
  TextColumn get recurrenceEndDateIso => text().nullable()();
  IntColumn get reminderMinutesBefore =>
      integer().withDefault(const Constant(10))();
  TextColumn get soundKey =>
      text().withDefault(const Constant('gentle_chime'))();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(true))();
}

class PrayerExceptions extends Table with SyncColumns {
  TextColumn get prayerId => text()();
  TextColumn get dateIso => text()(); // yyyy-MM-dd
  BoolColumn get isSkipped => boolean().withDefault(const Constant(false))();
  IntColumn get overrideTimeMinutes => integer().nullable()();
  TextColumn get overrideTitle => text().nullable()();
}

class PrayerCompletions extends Table with SyncColumns {
  TextColumn get prayerId => text()();
  TextColumn get dateIso => text()(); // yyyy-MM-dd
  IntColumn get completedAt => integer()();
}

class FastingPlans extends Table with SyncColumns {
  TextColumn get title => text()();
  TextColumn get fastingType => text()();
  TextColumn get themeKey => text().nullable()();
  TextColumn get startDateIso => text()();
  TextColumn get endDateIso => text()();
  TextColumn get reminderTimesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

class FastingDays extends Table with SyncColumns {
  TextColumn get fastingPlanId => text()();
  TextColumn get dateIso => text()();
  IntColumn get dayNumber => integer()();
  TextColumn get focusTitle => text().withDefault(const Constant(''))();
  TextColumn get scriptureRef => text().withDefault(const Constant(''))();
  TextColumn get prayerPoints => text().withDefault(const Constant(''))();
  TextColumn get personalNote => text().withDefault(const Constant(''))();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
}

class CalendarEvents extends Table with SyncColumns {
  TextColumn get title => text()();
  TextColumn get category =>
      text()(); // prayer | fasting | meditation | personal
  TextColumn get dateIso => text()();
  IntColumn get startMinutes => integer().nullable()();
  IntColumn get durationMinutes => integer().nullable()();
  TextColumn get recurrenceRule => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get linkedEntityId => text().nullable()();
}

class ExternalCalendarLinks extends Table {
  TextColumn get id => text()();
  TextColumn get qavahEventId => text()();
  TextColumn get provider => text()(); // device | google
  TextColumn get externalCalendarId => text()();
  TextColumn get externalEventId => text()();
  IntColumn get lastSyncedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class JournalEntries extends Table with SyncColumns {
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get entryDateIso => text()();
  TextColumn get linkedPrayerId => text().nullable()();
  TextColumn get linkedFastingPlanId => text().nullable()();
  TextColumn get linkedScriptureRef => text().nullable()();
  BoolColumn get isConflictCopy =>
      boolean().withDefault(const Constant(false))();
}

class SavedScriptures extends Table with SyncColumns {
  TextColumn get translation => text().withDefault(const Constant('KJV'))();
  IntColumn get bookId => integer()();
  IntColumn get chapter => integer()();
  IntColumn get verseStart => integer()();
  IntColumn get verseEnd => integer()();
  TextColumn get kind => text()(); // bookmark | highlight | note
  TextColumn get noteText => text().withDefault(const Constant(''))();
  TextColumn get strongsId => text().nullable()();
}

class Meditations extends Table with SyncColumns {
  TextColumn get scriptureRef => text()();
  TextColumn get translation => text().withDefault(const Constant('KJV'))();
  IntColumn get bookId => integer()();
  IntColumn get chapter => integer()();
  IntColumn get verseStart => integer()();
  IntColumn get verseEnd => integer()();
  TextColumn get reflectionNote => text().withDefault(const Constant(''))();
  IntColumn get scheduledMinutes => integer().nullable()();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(false))();
}

class ReadingProgressEntries extends Table with SyncColumns {
  TextColumn get translation => text().withDefault(const Constant('KJV'))();
  IntColumn get bookId => integer()();
  IntColumn get chapter => integer()();
  IntColumn get lastVerse => integer().withDefault(const Constant(1))();
  IntColumn get readAt => integer()();
}

class MoodEntries extends Table with SyncColumns {
  TextColumn get moodKey => text()();
  IntColumn get intensity => integer()(); // 1..10
  TextColumn get verifiedScriptureId => text()();
  TextColumn get encouragementText => text()();
  BoolColumn get usedAiEncouragement =>
      boolean().withDefault(const Constant(false))();
  TextColumn get personalNote => text().withDefault(const Constant(''))();
}

class ScheduledReminders extends Table {
  TextColumn get id => text()();
  TextColumn get sourceType =>
      text()(); // prayer | fasting | meditation | event
  TextColumn get sourceId => text()();
  IntColumn get notificationId => integer()();
  IntColumn get nextTriggerEpochMs => integer()();
  TextColumn get soundKey =>
      text().withDefault(const Constant('gentle_chime'))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SyncOutboxEntries extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // upsert | delete
  TextColumn get payloadJson => text()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get nextRetryAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
