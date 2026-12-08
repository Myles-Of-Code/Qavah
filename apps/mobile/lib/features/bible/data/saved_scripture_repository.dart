import 'package:drift/drift.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:uuid/uuid.dart';

/// Offline-first repository for bookmarks, highlights, verse notes, scheduled
/// meditations, and Bible reading progress/history.
class SavedScriptureRepository {
  SavedScriptureRepository({
    required this.database,
    required this.syncCoordinator,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final SyncCoordinator syncCoordinator;
  final Uuid _uuid;

  Stream<List<SavedScripture>> watchSaved(String userId) {
    return (database.select(database.savedScriptures)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<List<Meditation>> watchMeditations(String userId) {
    return (database.select(database.meditations)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<List<ReadingProgressEntry>> watchReadingHistory(
    String userId, {
    int limit = 15,
  }) {
    return (database.select(database.readingProgressEntries)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.readAt)])
          ..limit(limit))
        .watch();
  }

  Future<void> toggleBookmark({
    required String userId,
    required int bookId,
    required int chapter,
    required int verse,
    String translation = 'KJV',
  }) async {
    final existing =
        await (database.select(database.savedScriptures)..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.bookId.equals(bookId) &
                  t.chapter.equals(chapter) &
                  t.verseStart.equals(verse) &
                  t.kind.equals('bookmark') &
                  t.deletedAt.isNull(),
            ))
            .getSingleOrNull();

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    if (existing != null) {
      await (database.update(
        database.savedScriptures,
      )..where((t) => t.id.equals(existing.id))).write(
        SavedScripturesCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );
      await syncCoordinator.enqueueMutation(
        userId: userId,
        entityType: 'saved_scriptures',
        entityId: existing.id,
        operation: 'delete',
        payload: const {},
        nowEpochMs: now,
      );
      return;
    }

    final id = _uuid.v4();
    await database
        .into(database.savedScriptures)
        .insert(
          SavedScripturesCompanion.insert(
            id: id,
            userId: userId,
            createdAt: now,
            updatedAt: now,
            translation: Value(translation),
            bookId: bookId,
            chapter: chapter,
            verseStart: verse,
            verseEnd: verse,
            kind: 'bookmark',
          ),
        );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'saved_scriptures',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'translation': translation,
        'bookId': bookId,
        'chapter': chapter,
        'verseStart': verse,
        'verseEnd': verse,
        'kind': 'bookmark',
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
  }

  Future<void> toggleHighlight({
    required String userId,
    required int bookId,
    required int chapter,
    required int verse,
    String? strongsId,
    String translation = 'KJV',
  }) async {
    final existing =
        await (database.select(database.savedScriptures)..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.bookId.equals(bookId) &
                  t.chapter.equals(chapter) &
                  t.verseStart.equals(verse) &
                  t.kind.equals('highlight') &
                  t.deletedAt.isNull(),
            ))
            .getSingleOrNull();

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    if (existing != null) {
      await (database.update(
        database.savedScriptures,
      )..where((t) => t.id.equals(existing.id))).write(
        SavedScripturesCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );
      await syncCoordinator.enqueueMutation(
        userId: userId,
        entityType: 'saved_scriptures',
        entityId: existing.id,
        operation: 'delete',
        payload: const {},
        nowEpochMs: now,
      );
      return;
    }

    final id = _uuid.v4();
    await database
        .into(database.savedScriptures)
        .insert(
          SavedScripturesCompanion.insert(
            id: id,
            userId: userId,
            createdAt: now,
            updatedAt: now,
            translation: Value(translation),
            bookId: bookId,
            chapter: chapter,
            verseStart: verse,
            verseEnd: verse,
            kind: 'highlight',
            strongsId: Value(strongsId),
          ),
        );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'saved_scriptures',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'translation': translation,
        'bookId': bookId,
        'chapter': chapter,
        'verseStart': verse,
        'verseEnd': verse,
        'kind': 'highlight',
        'strongsId': strongsId,
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
  }

  Future<void> saveVerseNote({
    required String userId,
    required int bookId,
    required int chapter,
    required int verse,
    required String noteText,
    String translation = 'KJV',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = _uuid.v4();
    await database
        .into(database.savedScriptures)
        .insert(
          SavedScripturesCompanion.insert(
            id: id,
            userId: userId,
            createdAt: now,
            updatedAt: now,
            translation: Value(translation),
            bookId: bookId,
            chapter: chapter,
            verseStart: verse,
            verseEnd: verse,
            kind: 'note',
            noteText: Value(noteText.trim()),
          ),
        );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'saved_scriptures',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'translation': translation,
        'bookId': bookId,
        'chapter': chapter,
        'verseStart': verse,
        'verseEnd': verse,
        'kind': 'note',
        'noteText': noteText.trim(),
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
  }

  Future<void> deleteSavedItem({
    required String userId,
    required String id,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (database.update(
      database.savedScriptures,
    )..where((t) => t.id.equals(id))).write(
      SavedScripturesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncStatus: const Value('pending_delete'),
      ),
    );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'saved_scriptures',
      entityId: id,
      operation: 'delete',
      payload: const {},
      nowEpochMs: now,
    );
  }

  Future<void> saveMeditation({
    required String userId,
    required String scriptureRef,
    required int bookId,
    required int chapter,
    required int verseStart,
    required int verseEnd,
    required String reflectionNote,
    int? scheduledMinutes,
    String translation = 'KJV',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = _uuid.v4();
    await database
        .into(database.meditations)
        .insert(
          MeditationsCompanion.insert(
            id: id,
            userId: userId,
            createdAt: now,
            updatedAt: now,
            scriptureRef: scriptureRef,
            translation: Value(translation),
            bookId: bookId,
            chapter: chapter,
            verseStart: verseStart,
            verseEnd: verseEnd,
            reflectionNote: Value(reflectionNote.trim()),
            scheduledMinutes: Value(scheduledMinutes),
            reminderEnabled: Value(scheduledMinutes != null),
          ),
        );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'meditations',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'scriptureRef': scriptureRef,
        'translation': translation,
        'bookId': bookId,
        'chapter': chapter,
        'verseStart': verseStart,
        'verseEnd': verseEnd,
        'reflectionNote': reflectionNote.trim(),
        'scheduledMinutes': scheduledMinutes,
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
  }

  Future<void> deleteMeditation({
    required String userId,
    required String id,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (database.update(
      database.meditations,
    )..where((t) => t.id.equals(id))).write(
      MeditationsCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncStatus: const Value('pending_delete'),
      ),
    );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'meditations',
      entityId: id,
      operation: 'delete',
      payload: const {},
      nowEpochMs: now,
    );
  }

  Future<void> recordReadingPosition({
    required String userId,
    required int bookId,
    required int chapter,
    int lastVerse = 1,
    String translation = 'KJV',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = '${userId}_${bookId}_$chapter';
    await database
        .into(database.readingProgressEntries)
        .insertOnConflictUpdate(
          ReadingProgressEntriesCompanion(
            id: Value(id),
            userId: Value(userId),
            createdAt: Value(now),
            updatedAt: Value(now),
            translation: Value(translation),
            bookId: Value(bookId),
            chapter: Value(chapter),
            lastVerse: Value(lastVerse),
            readAt: Value(now),
            deletedAt: const Value(null),
          ),
        );
  }
}
