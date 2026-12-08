import 'package:cloud_functions/cloud_functions.dart';
import 'package:qavah_core/qavah_core.dart';

/// Contract for all server-verified administrative operations.
abstract class AdminRepository {
  Future<AdminDashboardMetrics> getDashboardMetrics();

  Future<List<AdminUserSummary>> listUsers({String query = '', int limit = 50});

  Future<void> setUserStatus({
    required String targetUid,
    required bool suspended,
    required String reason,
  });

  Future<void> setUserRole({
    required String targetUid,
    required AdminRole role,
    required String reason,
  });

  Future<List<CommunityReportItem>> listReports({
    String? status,
    int limit = 50,
  });

  Future<void> resolveReport({
    required String reportId,
    required String action, // 'dismiss' | 'hide_request'
    required String reason,
  });

  Future<List<CuratedContentItem>> listCuratedContent(
    CuratedCollectionType collection,
  );

  Future<String> upsertCuratedContent({
    required CuratedContentItem item,
    required String reason,
  });

  Future<void> deleteCuratedContent({
    required CuratedCollectionType collection,
    required String id,
    required String reason,
  });

  Future<List<AuditLogEntry>> listAuditLogs({
    String? action,
    String? actorUid,
    int limit = 50,
  });
}

/// Production implementation backed by Phase 7 Cloud Functions (`us-central1`).
class CloudFunctionsAdminRepository implements AdminRepository {
  CloudFunctionsAdminRepository({
    FirebaseFunctions? functions,
    bool firebaseReady = true,
  }) : _functions = firebaseReady
           ? (functions ?? FirebaseFunctions.instanceFor(region: 'us-central1'))
           : null;

  final FirebaseFunctions? _functions;

  HttpsCallable _callable(String name) {
    final fn = _functions;
    if (fn == null) {
      throw StateError(
        'Firebase Web is not configured. Supply --dart-define=FIREBASE_API_KEY=... or --dart-define=USE_FIREBASE_EMULATOR=true.',
      );
    }
    return fn.httpsCallable(name);
  }

  Map<String, dynamic> _asMap(Object? raw) {
    if (raw is Map) {
      return raw.map((k, v) => MapEntry(k.toString(), v));
    }
    return const <String, dynamic>{};
  }

  List<Map<String, dynamic>> _asListOfMaps(Object? raw) {
    if (raw is List) {
      return raw.map(_asMap).toList();
    }
    return const <Map<String, dynamic>>[];
  }

  @override
  Future<AdminDashboardMetrics> getDashboardMetrics() async {
    final res = await _callable('adminGetDashboardMetrics').call<dynamic>();
    return AdminDashboardMetrics.fromMap(_asMap(res.data));
  }

  @override
  Future<List<AdminUserSummary>> listUsers({
    String query = '',
    int limit = 50,
  }) async {
    final res = await _callable('adminListUsers')
        .call<dynamic>(<String, dynamic>{'query': query, 'limit': limit});
    final data = _asMap(res.data);
    return _asListOfMaps(data['users']).map(AdminUserSummary.fromMap).toList();
  }

  @override
  Future<void> setUserStatus({
    required String targetUid,
    required bool suspended,
    required String reason,
  }) async {
    await _callable('adminSetUserStatus').call<dynamic>(<String, dynamic>{
      'targetUid': targetUid,
      'suspended': suspended,
      'reason': reason.trim(),
    });
  }

  @override
  Future<void> setUserRole({
    required String targetUid,
    required AdminRole role,
    required String reason,
  }) async {
    await _callable('adminSetUserRole').call<dynamic>(<String, dynamic>{
      'targetUid': targetUid,
      'role': role.claimValue,
      'reason': reason.trim(),
    });
  }

  @override
  Future<List<CommunityReportItem>> listReports({
    String? status,
    int limit = 50,
  }) async {
    final res = await _callable('adminListReports')
        .call<dynamic>(<String, dynamic>{
          if (status != null && status.isNotEmpty) 'status': status,
          'limit': limit,
        });
    final data = _asMap(res.data);
    return _asListOfMaps(data['reports'])
        .map(CommunityReportItem.fromMap)
        .toList();
  }

  @override
  Future<void> resolveReport({
    required String reportId,
    required String action,
    required String reason,
  }) async {
    await _callable('adminResolveReport').call<dynamic>(<String, dynamic>{
      'reportId': reportId,
      'action': action,
      'reason': reason.trim(),
    });
  }

  @override
  Future<List<CuratedContentItem>> listCuratedContent(
    CuratedCollectionType collection,
  ) async {
    final res = await _callable(
      'adminListCuratedContent',
    ).call<dynamic>(<String, dynamic>{'collection': collection.collectionId});
    final data = _asMap(res.data);
    return _asListOfMaps(data['items'])
        .map(CuratedContentItem.fromMap)
        .toList();
  }

  @override
  Future<String> upsertCuratedContent({
    required CuratedContentItem item,
    required String reason,
  }) async {
    final res = await _callable('adminUpsertCuratedContent')
        .call<dynamic>(item.toPayload(auditReason: reason));
    final data = _asMap(res.data);
    return (data['id'] as String?) ?? item.id;
  }

  @override
  Future<void> deleteCuratedContent({
    required CuratedCollectionType collection,
    required String id,
    required String reason,
  }) async {
    await _callable('adminDeleteCuratedContent')
        .call<dynamic>(<String, dynamic>{
          'collection': collection.collectionId,
          'id': id,
          'reason': reason.trim(),
        });
  }

  @override
  Future<List<AuditLogEntry>> listAuditLogs({
    String? action,
    String? actorUid,
    int limit = 50,
  }) async {
    final res = await _callable('adminListAuditLogs')
        .call<dynamic>(<String, dynamic>{
          if (action != null && action.isNotEmpty) 'action': action,
          if (actorUid != null && actorUid.isNotEmpty) 'actorUid': actorUid,
          'limit': limit,
        });
    final data = _asMap(res.data);
    return _asListOfMaps(data['logs']).map(AuditLogEntry.fromMap).toList();
  }
}
