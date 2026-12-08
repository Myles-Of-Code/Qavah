import 'package:cloud_functions/cloud_functions.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/sync/sync_coordinator.dart';
import 'package:qavah_mobile/features/bible/data/bible_repository.dart';
import 'package:uuid/uuid.dart';

@immutable
class ResolvedMoodWord {
  const ResolvedMoodWord({
    required this.mood,
    required this.intensity,
    required this.recommendation,
    required this.verifiedVerseText,
    required this.encouragementText,
    required this.usedAiEncouragement,
  });

  final QavahMoodDefinition mood;
  final int intensity;
  final MoodWordRecommendation recommendation;

  /// Verbatim KJV text loaded directly from Qavah's read-only SQLite database.
  final String verifiedVerseText;
  final String encouragementText;
  final bool usedAiEncouragement;
}

/// Offline-first Mood & Word repository backed by Drift `MoodEntries`,
/// verified local KJV SQLite (`BibleRepository`), and optional opt-in Layer-2
/// `generateMoodReflection` Cloud Function.
class MoodRepository {
  MoodRepository({
    required this.database,
    required this.syncCoordinator,
    this.functions,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final SyncCoordinator syncCoordinator;
  final FirebaseFunctions? functions;
  final Uuid _uuid;

  Stream<List<MoodEntry>> watchHistory(String userId) {
    return (database.select(database.moodEntries)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// Resolves Layer-1 verified KJV passage offline from [bibleRepo] and
  /// optionally requests Layer-2 pastoral encouragement ONLY when
  /// [aiConsentOptIn] is explicitly true.
  Future<ResolvedMoodWord> resolveWord({
    required BibleRepository bibleRepo,
    required String moodKey,
    required int intensity,
    required bool aiConsentOptIn,
  }) async {
    final mood = MoodWordCatalog.moodByKey(moodKey);
    final rec = MoodWordCatalog.resolve(
      moodKey: mood.key,
      intensity: intensity,
    );

    // ALWAYS load Scripture text verbatim from verified local KJV SQLite.
    final chapterVerses = bibleRepo.getChapter(
      bookId: rec.bookId,
      chapter: rec.chapter,
      translation: 'KJV',
    );
    final matching = chapterVerses.where(
      (v) => v.verse >= rec.verseStart && v.verse <= rec.verseEnd,
    );
    final verseText = matching.isNotEmpty
        ? matching.map((v) => v.text).join(' ')
        : bibleRepo.getScriptureOfTheDay(DateTime.now()).text;

    var encouragement = rec.pastoralNote;
    var usedAi = false;

    if (aiConsentOptIn && functions != null) {
      try {
        final callable = functions!.httpsCallable('generateMoodReflection');
        final result = await callable.call<Map<String, dynamic>>({
          'moodKey': mood.key,
          'intensity': intensity.clamp(1, 10),
          'scriptureRef': rec.reference,
        });
        final data = result.data;
        final candidate = (data['encouragement'] ?? '').toString().trim();
        if (candidate.length >= 20) {
          encouragement = candidate;
          usedAi = data['usedAi'] == true;
        }
      } catch (_) {
        // Offline or Spark tier without deployed Functions: gracefully fall back to Layer 1.
      }
    }

    return ResolvedMoodWord(
      mood: mood,
      intensity: intensity.clamp(1, 10),
      recommendation: rec,
      verifiedVerseText: verseText,
      encouragementText: encouragement,
      usedAiEncouragement: usedAi,
    );
  }

  Future<String> saveCheckIn({
    required String userId,
    required ResolvedMoodWord resolved,
    String personalNote = '',
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = _uuid.v4();
    await database
        .into(database.moodEntries)
        .insert(
          MoodEntriesCompanion.insert(
            id: id,
            userId: userId,
            createdAt: now,
            updatedAt: now,
            moodKey: resolved.mood.key,
            intensity: resolved.intensity,
            verifiedScriptureId: resolved.recommendation.id,
            encouragementText: resolved.encouragementText,
            usedAiEncouragement: Value(resolved.usedAiEncouragement),
            personalNote: Value(personalNote.trim()),
          ),
        );

    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'mood_entries',
      entityId: id,
      operation: 'upsert',
      payload: {
        'id': id,
        'moodKey': resolved.mood.key,
        'intensity': resolved.intensity,
        'verifiedScriptureId': resolved.recommendation.id,
        'encouragementText': resolved.encouragementText,
        'usedAiEncouragement': resolved.usedAiEncouragement,
        'personalNote': personalNote.trim(),
        'createdAt': now,
        'updatedAt': now,
      },
      nowEpochMs: now,
    );
    return id;
  }

  Future<void> deleteCheckIn({
    required String userId,
    required String entryId,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (database.update(
      database.moodEntries,
    )..where((t) => t.id.equals(entryId))).write(
      MoodEntriesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncStatus: const Value('pending_delete'),
      ),
    );
    await syncCoordinator.enqueueMutation(
      userId: userId,
      entityType: 'mood_entries',
      entityId: entryId,
      operation: 'delete',
      payload: const {},
      nowEpochMs: now,
    );
  }
}
