import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';

@immutable
class PrayerCircleSummary {
  const PrayerCircleSummary({
    required this.id,
    required this.name,
    required this.description,
    required this.visibility,
    required this.memberCount,
    required this.streakDays,
    required this.prayingTodayCount,
    required this.isMember,
  });

  final String id;
  final String name;
  final String description;
  final String visibility; // private | public
  final int memberCount;
  final int streakDays;
  final int prayingTodayCount;
  final bool isMember;

  bool get isPublic => visibility == 'public';
}

@immutable
class CirclePrayerRequestItem {
  const CirclePrayerRequestItem({
    required this.id,
    required this.circleId,
    required this.body,
    required this.isAnonymous,
    required this.authorDisplayName,
    this.authorUid,
    required this.prayedCount,
    required this.hasPrayed,
    required this.createdAt,
  });

  final String id;
  final String circleId;
  final String body;
  final bool isAnonymous;
  final String authorDisplayName;
  final String? authorUid;
  final int prayedCount;
  final bool hasPrayed;
  final DateTime createdAt;
}

class PrayerCircleFailure implements Exception {
  const PrayerCircleFailure(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Abstract repository boundary for Private Invite Prayer Circles and Public
/// Communities, enforcing server-only anonymity and rate limits via Cloud Functions.
abstract interface class PrayerCircleRepository {
  Stream<List<PrayerCircleSummary>> watchPublicCircles(String currentUid);
  Stream<List<CirclePrayerRequestItem>> watchCircleRequests({
    required String circleId,
    required String currentUid,
  });
  Stream<Set<String>> watchBlockedUsers(String currentUid);

  Future<String> createCircle({
    required String name,
    required String description,
    required String visibility,
  });
  Future<String> createInviteCode(String circleId);
  Future<String> redeemInviteCode(String inviteCode);
  Future<void> joinPublicCircle(String circleId);
  Future<void> leaveCircle(String circleId);
  Future<void> postRequest({
    required String circleId,
    required String body,
    required bool isAnonymous,
  });
  Future<bool> togglePrayed({
    required String circleId,
    required String requestId,
  });
  Future<void> reportRequest({
    required String circleId,
    required String requestId,
    required String reason,
  });
  Future<void> blockUser({
    required String currentUid,
    required String targetUid,
  });
}

class FirebasePrayerCircleRepository implements PrayerCircleRepository {
  FirebasePrayerCircleRepository({
    required this.firestore,
    required this.functions,
  });

  final FirebaseFirestore? firestore;
  final FirebaseFunctions? functions;

  @override
  Stream<List<PrayerCircleSummary>> watchPublicCircles(String currentUid) {
    final db = firestore;
    if (db == null) return Stream.value(const []);
    return db
        .collection('circles')
        .where('visibility', isEqualTo: 'public')
        .snapshots()
        .map((snap) {
          return snap.docs
              .map((doc) {
                final d = doc.data();
                return PrayerCircleSummary(
                  id: doc.id,
                  name: (d['name'] ?? 'Prayer Circle').toString(),
                  description: (d['description'] ?? '').toString(),
                  visibility: (d['visibility'] ?? 'public').toString(),
                  memberCount: (d['memberCount'] as num?)?.toInt() ?? 0,
                  streakDays: (d['streakDays'] as num?)?.toInt() ?? 0,
                  prayingTodayCount:
                      (d['prayingTodayCount'] as num?)?.toInt() ?? 0,
                  isMember: d['ownerUid'] == currentUid,
                );
              })
              .toList(growable: false);
        });
  }

  @override
  Stream<List<CirclePrayerRequestItem>> watchCircleRequests({
    required String circleId,
    required String currentUid,
  }) {
    final db = firestore;
    if (db == null || circleId.isEmpty) return Stream.value(const []);
    return db
        .collection('circles')
        .doc(circleId)
        .collection('requests')
        .where('hidden', isEqualTo: false)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snap) {
          return snap.docs
              .map((doc) {
                final d = doc.data();
                final ts = d['createdAt'];
                final createdAt = ts is Timestamp
                    ? ts.toDate()
                    : DateTime.now();
                return CirclePrayerRequestItem(
                  id: doc.id,
                  circleId: circleId,
                  body: (d['body'] ?? '').toString(),
                  isAnonymous: d['isAnonymous'] == true,
                  authorDisplayName: (d['authorDisplayName'] ?? 'Anonymous')
                      .toString(),
                  authorUid: d['authorUid']?.toString(),
                  prayedCount: (d['prayedCount'] as num?)?.toInt() ?? 0,
                  hasPrayed: false,
                  createdAt: createdAt,
                );
              })
              .toList(growable: false);
        });
  }

  @override
  Stream<Set<String>> watchBlockedUsers(String currentUid) {
    final db = firestore;
    if (db == null || currentUid == 'local_device') {
      return Stream.value(const <String>{});
    }
    return db
        .collection('users')
        .doc(currentUid)
        .collection('blocked_users')
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.id).toSet());
  }

  Future<Map<String, dynamic>> _callFunction(
    String name,
    Map<String, Object?> payload,
  ) async {
    final fn = functions;
    if (fn == null) {
      throw const PrayerCircleFailure(
        'Prayer Circle requires a signed-in Firebase connection.',
      );
    }
    try {
      final res = await fn.httpsCallable(name).call<dynamic>(payload);
      if (res.data is Map) {
        return Map<String, dynamic>.from(res.data as Map);
      }
      return const {};
    } on FirebaseFunctionsException catch (e) {
      if (e.code == 'not-found' || e.code == 'unimplemented') {
        throw const PrayerCircleFailure(
          'Prayer Circle Cloud Functions are ready in code and awaiting Blaze deployment on this Firebase project.',
        );
      }
      throw PrayerCircleFailure(e.message ?? 'Unable to complete action.');
    } catch (_) {
      throw const PrayerCircleFailure(
        'Unable to reach Qavah Prayer Circle service. Check your connection.',
      );
    }
  }

  @override
  Future<String> createCircle({
    required String name,
    required String description,
    required String visibility,
  }) async {
    final data = await _callFunction('createCircle', {
      'name': name.trim(),
      'description': description.trim(),
      'visibility': visibility,
    });
    return (data['circleId'] ?? '').toString();
  }

  @override
  Future<String> createInviteCode(String circleId) async {
    final data = await _callFunction('createCircleInvite', {
      'circleId': circleId,
    });
    return (data['inviteCode'] ?? '').toString();
  }

  @override
  Future<String> redeemInviteCode(String inviteCode) async {
    final data = await _callFunction('redeemCircleInvite', {
      'inviteCode': inviteCode.trim(),
    });
    return (data['circleId'] ?? '').toString();
  }

  @override
  Future<void> joinPublicCircle(String circleId) async {
    await _callFunction('joinPublicCircle', {'circleId': circleId});
  }

  @override
  Future<void> leaveCircle(String circleId) async {
    await _callFunction('leaveCircle', {'circleId': circleId});
  }

  @override
  Future<void> postRequest({
    required String circleId,
    required String body,
    required bool isAnonymous,
  }) async {
    await _callFunction('postPrayerRequest', {
      'circleId': circleId,
      'body': body.trim(),
      'isAnonymous': isAnonymous,
    });
  }

  @override
  Future<bool> togglePrayed({
    required String circleId,
    required String requestId,
  }) async {
    final data = await _callFunction('togglePrayedForRequest', {
      'circleId': circleId,
      'requestId': requestId,
    });
    return data['prayed'] == true;
  }

  @override
  Future<void> reportRequest({
    required String circleId,
    required String requestId,
    required String reason,
  }) async {
    await _callFunction('reportPrayerRequest', {
      'circleId': circleId,
      'requestId': requestId,
      'reason': reason,
    });
  }

  @override
  Future<void> blockUser({
    required String currentUid,
    required String targetUid,
  }) async {
    final db = firestore;
    if (db == null) return;
    await db
        .collection('users')
        .doc(currentUid)
        .collection('blocked_users')
        .doc(targetUid)
        .set({'blockedAt': FieldValue.serverTimestamp()});
  }
}
