/// Administrative RBAC roles enforced via Firebase Auth Custom Claims.
enum AdminRole {
  admin('admin', 'Administrator'),
  moderator('moderator', 'Moderator'),
  user('user', 'Member');

  const AdminRole(this.claimValue, this.label);

  final String claimValue;
  final String label;

  bool get isPrivileged =>
      this == AdminRole.admin || this == AdminRole.moderator;
  bool get canManageUsers => this == AdminRole.admin;
  bool get canEditCuratedContent => this == AdminRole.admin;
  bool get canViewAuditLogs => this == AdminRole.admin;
  bool get canModerateReports => isPrivileged;

  static AdminRole fromClaim(Object? raw) {
    if (raw is String) {
      switch (raw.trim().toLowerCase()) {
        case 'admin':
          return AdminRole.admin;
        case 'moderator':
          return AdminRole.moderator;
      }
    }
    return AdminRole.user;
  }
}

/// Curated collections manageable through the Admin Panel.
///
/// KJV 1769 Scripture text itself is strictly immutable and never editable here.
enum CuratedCollectionType {
  scriptureCatalog(
    'scripture_catalog',
    'Daily Passages',
    'Curated KJV passage references and devotional themes. Verse text stays verbatim KJV 1769.',
  ),
  moodRecommendations(
    'mood_recommendations',
    'Mood Recommendations',
    'Curated Mood & Word Scripture reference pairings and pastoral reflection notes.',
  ),
  fastingThemes(
    'fasting_themes',
    'Fasting Themes',
    'Guided fasting focus topics paired with KJV anchor references.',
  ),
  announcements(
    'announcements',
    'Announcements',
    'In-app community announcements and release notices.',
  );

  const CuratedCollectionType(this.collectionId, this.label, this.description);

  final String collectionId;
  final String label;
  final String description;

  static CuratedCollectionType fromCollectionId(String value) {
    for (final item in CuratedCollectionType.values) {
      if (item.collectionId == value) {
        return item;
      }
    }
    throw ArgumentError.value(value, 'value', 'Unknown curated collection');
  }
}

/// Validations shared between the Flutter Web Admin Panel and tests.
class CuratedContentValidator {
  CuratedContentValidator._();

  /// Canonical Bible reference format, e.g. `Psalm 23:1-6`, `1 John 4:18`, `Romans 8:28`.
  static final RegExp canonicalReferencePattern = RegExp(
    r'^(?:[1-3]\s)?[A-Z][a-zA-Z]+(?:\s(?:of\s)?[A-Z][a-zA-Z]+)*\s\d{1,3}:\d{1,3}(?:[-–]\d{1,3})?$',
  );

  static String? validateAuditReason(String? reason) {
    final trimmed = reason?.trim() ?? '';
    if (trimmed.length < 5) {
      return 'Provide an audit reason of at least 5 characters.';
    }
    if (trimmed.length > 300) {
      return 'Audit reason must be 300 characters or fewer.';
    }
    return null;
  }

  static String? validateTitle(String? title) {
    final trimmed = title?.trim() ?? '';
    if (trimmed.length < 2) {
      return 'Title must be at least 2 characters.';
    }
    if (trimmed.length > 120) {
      return 'Title must be 120 characters or fewer.';
    }
    return null;
  }

  static String? validateReference({
    required CuratedCollectionType collection,
    required String? reference,
  }) {
    final trimmed = reference?.trim() ?? '';
    if (collection == CuratedCollectionType.announcements) {
      if (trimmed.isEmpty) return null;
      return canonicalReferencePattern.hasMatch(trimmed)
          ? null
          : 'Enter a canonical KJV reference (e.g. Psalm 23:1-6) or leave blank.';
    }
    if (trimmed.isEmpty) {
      return 'A canonical KJV reference is required (e.g. Isaiah 40:31).';
    }
    if (!canonicalReferencePattern.hasMatch(trimmed)) {
      return 'Use canonical Book Chapter:Verse format (e.g. Romans 8:28 or 1 John 4:18).';
    }
    return null;
  }

  static String? validateSummary(String? summary) {
    final trimmed = summary?.trim() ?? '';
    if (trimmed.length < 8) {
      return 'Editorial summary must be at least 8 characters.';
    }
    if (trimmed.length > 500) {
      return 'Editorial summary must be 500 characters or fewer.';
    }
    return null;
  }
}

/// Live overview metrics displayed on the Admin Dashboard.
class AdminDashboardMetrics {
  const AdminDashboardMetrics({
    required this.usersCount,
    required this.activeCirclesCount,
    required this.openReportsCount,
    required this.curatedItemsCount,
    required this.recentAuditCount,
    required this.environment,
    required this.generatedAt,
  });

  final int usersCount;
  final int activeCirclesCount;
  final int openReportsCount;
  final int curatedItemsCount;
  final int recentAuditCount;
  final String environment;
  final DateTime generatedAt;

  factory AdminDashboardMetrics.fromMap(Map<String, dynamic> map) {
    return AdminDashboardMetrics(
      usersCount: (map['usersCount'] as num?)?.toInt() ?? 0,
      activeCirclesCount: (map['activeCirclesCount'] as num?)?.toInt() ?? 0,
      openReportsCount: (map['openReportsCount'] as num?)?.toInt() ?? 0,
      curatedItemsCount: (map['curatedItemsCount'] as num?)?.toInt() ?? 0,
      recentAuditCount: (map['recentAuditCount'] as num?)?.toInt() ?? 0,
      environment: (map['environment'] as String?) ?? 'dev',
      generatedAt:
          _parseTimestamp(map['generatedAt']) ?? DateTime.now().toUtc(),
    );
  }
}

/// Safe account metadata projected by `adminListUsers`.
///
/// Explicitly excludes private journal entries, mood entries, prayer lists,
/// and fasting notes.
class AdminUserSummary {
  const AdminUserSummary({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.role,
    required this.accountStatus,
    this.createdAt,
    this.lastSignInAt,
  });

  final String uid;
  final String displayName;
  final String email;
  final AdminRole role;
  final String accountStatus; // 'active' | 'suspended'
  final DateTime? createdAt;
  final DateTime? lastSignInAt;

  bool get isSuspended => accountStatus == 'suspended';

  factory AdminUserSummary.fromMap(Map<String, dynamic> map) {
    return AdminUserSummary(
      uid: (map['uid'] as String?) ?? '',
      displayName: (map['displayName'] as String?) ?? 'Unnamed Member',
      email: (map['email'] as String?) ?? '',
      role: AdminRole.fromClaim(map['role']),
      accountStatus: (map['accountStatus'] as String?) ?? 'active',
      createdAt: _parseTimestamp(map['createdAt']),
      lastSignInAt: _parseTimestamp(map['lastSignInAt']),
    );
  }
}

/// Moderation queue report record from `community_reports`.
///
/// Anonymous request authors are never exposed in this DTO.
class CommunityReportItem {
  const CommunityReportItem({
    required this.reportId,
    required this.circleId,
    required this.requestId,
    required this.reason,
    required this.status,
    required this.reporterUid,
    required this.requestExcerpt,
    required this.requestHidden,
    required this.isAnonymousRequest,
    this.createdAt,
    this.resolvedAt,
    this.resolvedByUid,
    this.resolutionAction,
    this.resolutionNote,
  });

  final String reportId;
  final String circleId;
  final String requestId;
  final String reason;
  final String status; // 'open' | 'resolved' | 'dismissed'
  final String reporterUid;
  final String requestExcerpt;
  final bool requestHidden;
  final bool isAnonymousRequest;
  final DateTime? createdAt;
  final DateTime? resolvedAt;
  final String? resolvedByUid;
  final String? resolutionAction;
  final String? resolutionNote;

  bool get isOpen => status == 'open';

  factory CommunityReportItem.fromMap(Map<String, dynamic> map) {
    return CommunityReportItem(
      reportId: (map['reportId'] as String?) ?? '',
      circleId: (map['circleId'] as String?) ?? '',
      requestId: (map['requestId'] as String?) ?? '',
      reason: (map['reason'] as String?) ?? '',
      status: (map['status'] as String?) ?? 'open',
      reporterUid: (map['reporterUid'] as String?) ?? '',
      requestExcerpt: (map['requestExcerpt'] as String?) ?? '',
      requestHidden: (map['requestHidden'] as bool?) ?? false,
      isAnonymousRequest: (map['isAnonymousRequest'] as bool?) ?? true,
      createdAt: _parseTimestamp(map['createdAt']),
      resolvedAt: _parseTimestamp(map['resolvedAt']),
      resolvedByUid: map['resolvedByUid'] as String?,
      resolutionAction: map['resolutionAction'] as String?,
      resolutionNote: map['resolutionNote'] as String?,
    );
  }
}

/// Curated content document managed by administrators.
class CuratedContentItem {
  const CuratedContentItem({
    required this.id,
    required this.collection,
    required this.title,
    required this.summary,
    required this.published,
    this.scriptureReference,
    this.translation = 'KJV',
    this.tag,
    this.orderIndex = 0,
    this.updatedAt,
    this.updatedByUid,
  });

  final String id;
  final CuratedCollectionType collection;
  final String title;
  final String summary;
  final bool published;
  final String? scriptureReference;
  final String translation;
  final String? tag;
  final int orderIndex;
  final DateTime? updatedAt;
  final String? updatedByUid;

  factory CuratedContentItem.fromMap(Map<String, dynamic> map) {
    return CuratedContentItem(
      id: (map['id'] as String?) ?? '',
      collection: CuratedCollectionType.fromCollectionId(
        (map['collection'] as String?) ?? 'scripture_catalog',
      ),
      title: (map['title'] as String?) ?? '',
      summary: (map['summary'] as String?) ?? '',
      published: (map['published'] as bool?) ?? true,
      scriptureReference: map['scriptureReference'] as String?,
      translation: (map['translation'] as String?) ?? 'KJV',
      tag: map['tag'] as String?,
      orderIndex: (map['orderIndex'] as num?)?.toInt() ?? 0,
      updatedAt: _parseTimestamp(map['updatedAt']),
      updatedByUid: map['updatedByUid'] as String?,
    );
  }

  Map<String, dynamic> toPayload({required String auditReason}) {
    return <String, dynamic>{
      if (id.isNotEmpty) 'id': id,
      'collection': collection.collectionId,
      'title': title.trim(),
      'summary': summary.trim(),
      'published': published,
      if (scriptureReference != null && scriptureReference!.trim().isNotEmpty)
        'scriptureReference': scriptureReference!.trim(),
      'translation': 'KJV',
      if (tag != null && tag!.trim().isNotEmpty) 'tag': tag!.trim(),
      'orderIndex': orderIndex,
      'reason': auditReason.trim(),
    };
  }
}

/// Immutable server-generated administrative audit log record.
class AuditLogEntry {
  const AuditLogEntry({
    required this.logId,
    required this.actorUid,
    required this.actorRole,
    required this.action,
    required this.targetType,
    required this.targetId,
    required this.reason,
    required this.timestamp,
    this.metadata = const <String, dynamic>{},
  });

  final String logId;
  final String actorUid;
  final AdminRole actorRole;
  final String action;
  final String targetType;
  final String targetId;
  final String reason;
  final DateTime timestamp;
  final Map<String, dynamic> metadata;

  factory AuditLogEntry.fromMap(Map<String, dynamic> map) {
    final rawMeta = map['metadata'];
    return AuditLogEntry(
      logId: (map['logId'] as String?) ?? '',
      actorUid: (map['actorUid'] as String?) ?? '',
      actorRole: AdminRole.fromClaim(map['actorRole']),
      action: (map['action'] as String?) ?? '',
      targetType: (map['targetType'] as String?) ?? '',
      targetId: (map['targetId'] as String?) ?? '',
      reason: (map['reason'] as String?) ?? '',
      timestamp: _parseTimestamp(map['timestamp']) ?? DateTime.now().toUtc(),
      metadata: rawMeta is Map
          ? rawMeta.map((k, v) => MapEntry(k.toString(), v))
          : const <String, dynamic>{},
    );
  }
}

DateTime? _parseTimestamp(Object? value) {
  if (value == null) return null;
  if (value is DateTime) return value.toUtc();
  if (value is int) {
    return DateTime.fromMillisecondsSinceEpoch(value, isUtc: true);
  }
  if (value is String && value.isNotEmpty) {
    return DateTime.tryParse(value)?.toUtc();
  }
  return null;
}
