import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/database/scripture_database.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:qavah_mobile/features/bible/data/saved_scripture_repository.dart';
import 'package:qavah_mobile/features/calendar/data/calendar_repository.dart';
import 'package:qavah_mobile/features/fasting/data/fasting_repository.dart';
import 'package:qavah_mobile/features/journal/data/journal_repository.dart';
import 'package:qavah_mobile/features/mood/data/mood_repository.dart';
import 'package:qavah_mobile/features/prayer/data/prayer_repository.dart';
import 'package:qavah_mobile/features/prayer_circle/data/prayer_circle_repository.dart';
import 'package:qavah_mobile/features/profile/data/personal_data_service.dart';

/// Resolves the active user ID (`uid` when signed in, `'local_device'` fallback).
final activeUserIdProvider = Provider<String>((ref) {
  final user = ref.watch(authUserProvider).value;
  return user?.uid ?? 'local_device';
});

/// Opens the bundled read-only KJV + Strong's SQLite reference database once.
final scriptureDatabaseProvider = FutureProvider<ScriptureDatabase>((
  ref,
) async {
  final db = await ScriptureDatabase.openFromAsset();
  ref.onDispose(db.close);
  return db;
});

/// Multi-translation Bible repository (KJV active at launch; licensed adapters ready).
final bibleRepositoryProvider = FutureProvider<BibleRepository>((ref) async {
  final db = await ref.watch(scriptureDatabaseProvider.future);
  return LocalSqliteBibleRepository(db);
});

final savedScriptureRepositoryProvider = Provider<SavedScriptureRepository>((
  ref,
) {
  return SavedScriptureRepository(
    database: ref.watch(qavahDatabaseProvider),
    syncCoordinator: ref.watch(syncCoordinatorProvider),
  );
});

final prayerRepositoryProvider = Provider<PrayerRepository>((ref) {
  return PrayerRepository(
    database: ref.watch(qavahDatabaseProvider),
    syncCoordinator: ref.watch(syncCoordinatorProvider),
  );
});

final fastingRepositoryProvider = Provider<FastingRepository>((ref) {
  return FastingRepository(
    database: ref.watch(qavahDatabaseProvider),
    syncCoordinator: ref.watch(syncCoordinatorProvider),
  );
});

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(
    database: ref.watch(qavahDatabaseProvider),
    syncCoordinator: ref.watch(syncCoordinatorProvider),
  );
});

final journalRepositoryProvider = Provider<JournalRepository>((ref) {
  return JournalRepository(
    database: ref.watch(qavahDatabaseProvider),
    syncCoordinator: ref.watch(syncCoordinatorProvider),
  );
});

final personalDataServiceProvider = Provider<PersonalDataService>((ref) {
  return PersonalDataService(database: ref.watch(qavahDatabaseProvider));
});

final moodRepositoryProvider = Provider<MoodRepository>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapProvider);
  return MoodRepository(
    database: ref.watch(qavahDatabaseProvider),
    syncCoordinator: ref.watch(syncCoordinatorProvider),
    functions: bootstrap.isConfigured ? FirebaseFunctions.instance : null,
  );
});

final prayerCircleRepositoryProvider = Provider<PrayerCircleRepository>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapProvider);
  return FirebasePrayerCircleRepository(
    firestore: bootstrap.isConfigured ? FirebaseFirestore.instance : null,
    functions: bootstrap.isConfigured ? FirebaseFunctions.instance : null,
  );
});

/// Reactive stream of the active user's persisted settings row.
final userSettingsProvider = StreamProvider<UserSettingsTableData>((ref) {
  final db = ref.watch(qavahDatabaseProvider);
  const key = 'local_device';
  return db.watchSettings(key).map((row) {
    if (row != null) return row;
    return const UserSettingsTableData(
      userId: key,
      themeMode: 'light',
      appLocale: 'en',
      defaultTranslation: 'KJV',
      bibleFontSize: 20.0,
      bibleLineSpacing: 1.6,
      showVerseNumbers: true,
      firstDayOfWeek: 1,
      notificationsEnabled: true,
      hapticsEnabled: true,
      biometricJournalLock: false,
      journalCloudSyncOptIn: false,
      aiMoodConsentOptIn: false,
      googleCalendarSyncEnabled: false,
      deviceCalendarSyncEnabled: false,
      updatedAt: 0,
    );
  });
});

/// Updates individual user preference fields cleanly in Drift.
class UserSettingsController {
  UserSettingsController(this._db);

  final QavahDatabase _db;
  static const String _key = 'local_device';

  Future<void> update({
    double? bibleFontSize,
    double? bibleLineSpacing,
    bool? showVerseNumbers,
    int? firstDayOfWeek,
    bool? journalCloudSyncOptIn,
    bool? hapticsEnabled,
    bool? notificationsEnabled,
    bool? biometricJournalLock,
    bool? deviceCalendarSyncEnabled,
    bool? googleCalendarSyncEnabled,
    bool? aiMoodConsentOptIn,
  }) async {
    final existing = await _db.getSettings(_key);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await _db.upsertSettings(
      UserSettingsTableCompanion(
        userId: const Value(_key),
        themeMode: Value(existing?.themeMode ?? 'light'),
        appLocale: Value(existing?.appLocale ?? 'en'),
        defaultTranslation: Value(existing?.defaultTranslation ?? 'KJV'),
        bibleFontSize: Value(bibleFontSize ?? existing?.bibleFontSize ?? 20.0),
        bibleLineSpacing: Value(
          bibleLineSpacing ?? existing?.bibleLineSpacing ?? 1.6,
        ),
        showVerseNumbers: Value(
          showVerseNumbers ?? existing?.showVerseNumbers ?? true,
        ),
        firstDayOfWeek: Value(firstDayOfWeek ?? existing?.firstDayOfWeek ?? 1),
        notificationsEnabled: Value(
          notificationsEnabled ?? existing?.notificationsEnabled ?? true,
        ),
        hapticsEnabled: Value(
          hapticsEnabled ?? existing?.hapticsEnabled ?? true,
        ),
        biometricJournalLock: Value(
          biometricJournalLock ?? existing?.biometricJournalLock ?? false,
        ),
        journalCloudSyncOptIn: Value(
          journalCloudSyncOptIn ?? existing?.journalCloudSyncOptIn ?? false,
        ),
        aiMoodConsentOptIn: Value(
          aiMoodConsentOptIn ?? existing?.aiMoodConsentOptIn ?? false,
        ),
        googleCalendarSyncEnabled: Value(
          googleCalendarSyncEnabled ??
              existing?.googleCalendarSyncEnabled ??
              false,
        ),
        deviceCalendarSyncEnabled: Value(
          deviceCalendarSyncEnabled ??
              existing?.deviceCalendarSyncEnabled ??
              false,
        ),
        updatedAt: Value(now),
      ),
    );
  }
}

final userSettingsControllerProvider = Provider<UserSettingsController>((ref) {
  return UserSettingsController(ref.watch(qavahDatabaseProvider));
});

/// Live user profile row (`displayName`, `dateOfBirthIso`) from local Drift DB.
final userProfileRowProvider = StreamProvider<UserProfile?>((ref) {
  final db = ref.watch(qavahDatabaseProvider);
  final uid = ref.watch(activeUserIdProvider);
  return (db.select(
    db.userProfiles,
  )..where((t) => t.id.equals(uid) & t.deletedAt.isNull())).watchSingleOrNull();
});

/// Live feature data streams scoped to the active user.
final prayersStreamProvider = StreamProvider<List<Prayer>>((ref) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(prayerRepositoryProvider).watchPrayers(uid);
});

final prayerExceptionsStreamProvider = StreamProvider<List<PrayerException>>((
  ref,
) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(prayerRepositoryProvider).watchExceptions(uid);
});

final prayerCompletionsStreamProvider = StreamProvider<List<PrayerCompletion>>((
  ref,
) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(prayerRepositoryProvider).watchCompletions(uid);
});

final fastingPlansStreamProvider = StreamProvider<List<FastingPlan>>((ref) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(fastingRepositoryProvider).watchPlans(uid);
});

final fastingDaysStreamProvider =
    StreamProvider.family<List<FastingDay>, String>((ref, planId) {
      return ref.watch(fastingRepositoryProvider).watchDaysForPlan(planId);
    });

final calendarEventsStreamProvider = StreamProvider<List<CalendarEvent>>((ref) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(calendarRepositoryProvider).watchEvents(uid);
});

final journalEntriesStreamProvider =
    StreamProvider.family<List<JournalEntry>, String>((ref, query) {
      final uid = ref.watch(activeUserIdProvider);
      return ref
          .watch(journalRepositoryProvider)
          .watchEntries(uid, query: query);
    });

final savedScripturesStreamProvider = StreamProvider<List<SavedScripture>>((
  ref,
) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(savedScriptureRepositoryProvider).watchSaved(uid);
});

final meditationsStreamProvider = StreamProvider<List<Meditation>>((ref) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(savedScriptureRepositoryProvider).watchMeditations(uid);
});

final readingHistoryStreamProvider = StreamProvider<List<ReadingProgressEntry>>(
  (ref) {
    final uid = ref.watch(activeUserIdProvider);
    return ref.watch(savedScriptureRepositoryProvider).watchReadingHistory(uid);
  },
);

final moodHistoryStreamProvider = StreamProvider<List<MoodEntry>>((ref) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(moodRepositoryProvider).watchHistory(uid);
});

final publicCirclesStreamProvider = StreamProvider<List<PrayerCircleSummary>>((
  ref,
) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(prayerCircleRepositoryProvider).watchPublicCircles(uid);
});

final circleRequestsStreamProvider =
    StreamProvider.family<List<CirclePrayerRequestItem>, String>((
      ref,
      circleId,
    ) {
      final uid = ref.watch(activeUserIdProvider);
      return ref
          .watch(prayerCircleRepositoryProvider)
          .watchCircleRequests(circleId: circleId, currentUid: uid);
    });

final blockedUsersStreamProvider = StreamProvider<Set<String>>((ref) {
  final uid = ref.watch(activeUserIdProvider);
  return ref.watch(prayerCircleRepositoryProvider).watchBlockedUsers(uid);
});

/// Currently selected Bible reader coordinates (bookId 1..66, chapter, optional highlight verse).
class BibleReaderLocation {
  const BibleReaderLocation({
    this.bookId = 23, // Isaiah
    this.chapter = 40,
    this.selectedVerse = 31,
  });

  final int bookId;
  final int chapter;
  final int? selectedVerse;

  BibleReaderLocation copyWith({
    int? bookId,
    int? chapter,
    int? selectedVerse,
    bool clearSelectedVerse = false,
  }) {
    return BibleReaderLocation(
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      selectedVerse: clearSelectedVerse
          ? null
          : (selectedVerse ?? this.selectedVerse),
    );
  }
}

class BibleReaderLocationNotifier extends Notifier<BibleReaderLocation> {
  @override
  BibleReaderLocation build() => const BibleReaderLocation();

  void open({required int bookId, required int chapter, int? verse}) {
    state = BibleReaderLocation(
      bookId: bookId,
      chapter: chapter,
      selectedVerse: verse,
    );
    final uid = ref.read(activeUserIdProvider);
    unawaited(
      ref
          .read(savedScriptureRepositoryProvider)
          .recordReadingPosition(
            userId: uid,
            bookId: bookId,
            chapter: chapter,
            lastVerse: verse ?? 1,
          ),
    );
  }

  void selectVerse(int? verse) {
    state = state.copyWith(
      selectedVerse: verse,
      clearSelectedVerse: verse == null,
    );
  }
}

final bibleReaderLocationProvider =
    NotifierProvider<BibleReaderLocationNotifier, BibleReaderLocation>(
      BibleReaderLocationNotifier.new,
    );
