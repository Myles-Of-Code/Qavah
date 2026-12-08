import 'dart:convert';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:uuid/uuid.dart';

/// Coordinates offline-first mutations stored in Drift's `sync_outbox_entries`
/// table with user-owned Cloud Firestore subcollections (`users/{uid}/...`).
///
/// Design invariants:
/// - Writes succeed offline immediately in Drift first.
/// - Outbox items retry with capped exponential backoff when connectivity returns.
/// - Private journals are only enqueued when the user opts into cloud backup.
class SyncCoordinator {
  SyncCoordinator({required this.database, this.firestore, Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final QavahDatabase database;
  final FirebaseFirestore? firestore;
  final Uuid _uuid;

  static const Set<String> allowedUserCollections = <String>{
    'prayers',
    'prayer_completions',
    'fasting_plans',
    'fasting_days',
    'calendar_events',
    'journal_entries',
    'saved_scriptures',
    'meditations',
    'reading_progress',
    'mood_entries',
  };

  /// Queues a local mutation for background cloud synchronization.
  Future<String> enqueueMutation({
    required String userId,
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, Object?> payload,
    int? nowEpochMs,
  }) async {
    if (!allowedUserCollections.contains(entityType)) {
      throw ArgumentError.value(
        entityType,
        'entityType',
        'Unsupported sync collection.',
      );
    }
    final ts = nowEpochMs ?? DateTime.now().toUtc().millisecondsSinceEpoch;
    final outboxId = _uuid.v4();
    await database.enqueueOutbox(
      SyncOutboxEntriesCompanion(
        id: Value(outboxId),
        userId: Value(userId),
        entityType: Value(entityType),
        entityId: Value(entityId),
        operation: Value(operation),
        payloadJson: Value(jsonEncode(payload)),
        retryCount: const Value(0),
        createdAt: Value(ts),
        nextRetryAt: Value(ts),
      ),
    );
    return outboxId;
  }

  /// Flushes eligible outbox items to Firestore for [userId].
  /// Returns the count of successfully synchronized mutations.
  Future<int> flushPending({required String userId, int? nowEpochMs}) async {
    final activeFirestore = firestore;
    if (activeFirestore == null) {
      return 0;
    }

    final now = nowEpochMs ?? DateTime.now().toUtc().millisecondsSinceEpoch;
    final pending = await database.getPendingOutbox(
      userId: userId,
      nowEpochMs: now,
    );

    var syncedCount = 0;
    for (final entry in pending) {
      try {
        final docRef = activeFirestore
            .collection('users')
            .doc(userId)
            .collection(entry.entityType)
            .doc(entry.entityId);

        if (entry.operation == 'delete') {
          await docRef.set(<String, Object?>{
            'deletedAt': now,
            'serverUpdatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        } else {
          final decoded = jsonDecode(entry.payloadJson) as Map<String, dynamic>;
          await docRef.set(<String, Object?>{
            ...decoded,
            'serverUpdatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }

        await database.removeOutboxEntry(entry.id);
        syncedCount++;
      } catch (e) {
        final nextRetryCount = entry.retryCount + 1;
        final backoffSeconds = math.min(
          3600,
          math.pow(2, nextRetryCount).toInt() * 5,
        );
        await database.markOutboxFailure(
          id: entry.id,
          nextRetryCount: nextRetryCount,
          nextRetryAtMs: now + (backoffSeconds * 1000),
          errorMessage: e.toString(),
        );
      }
    }

    return syncedCount;
  }
}
