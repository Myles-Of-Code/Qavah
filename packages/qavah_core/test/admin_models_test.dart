import 'package:qavah_core/qavah_core.dart';
import 'package:test/test.dart';

void main() {
  group('AdminRole RBAC helpers', () {
    test('parses custom claim values strictly and defaults to user', () {
      expect(AdminRole.fromClaim('admin'), AdminRole.admin);
      expect(AdminRole.fromClaim('moderator'), AdminRole.moderator);
      expect(AdminRole.fromClaim('ADMIN'), AdminRole.admin);
      expect(AdminRole.fromClaim('superadmin'), AdminRole.user);
      expect(AdminRole.fromClaim(null), AdminRole.user);
      expect(AdminRole.fromClaim(123), AdminRole.user);
    });

    test('enforces capability matrix between admin, moderator, and user', () {
      expect(AdminRole.admin.isPrivileged, isTrue);
      expect(AdminRole.admin.canManageUsers, isTrue);
      expect(AdminRole.admin.canEditCuratedContent, isTrue);
      expect(AdminRole.admin.canViewAuditLogs, isTrue);
      expect(AdminRole.admin.canModerateReports, isTrue);

      expect(AdminRole.moderator.isPrivileged, isTrue);
      expect(AdminRole.moderator.canManageUsers, isFalse);
      expect(AdminRole.moderator.canEditCuratedContent, isFalse);
      expect(AdminRole.moderator.canViewAuditLogs, isFalse);
      expect(AdminRole.moderator.canModerateReports, isTrue);

      expect(AdminRole.user.isPrivileged, isFalse);
      expect(AdminRole.user.canModerateReports, isFalse);
    });
  });

  group('CuratedContentValidator', () {
    test(
      'validates canonical KJV references and rejects malformed strings',
      () {
        expect(
          CuratedContentValidator.validateReference(
            collection: CuratedCollectionType.scriptureCatalog,
            reference: 'Psalm 23:1-6',
          ),
          isNull,
        );
        expect(
          CuratedContentValidator.validateReference(
            collection: CuratedCollectionType.moodRecommendations,
            reference: '1 John 4:18',
          ),
          isNull,
        );
        expect(
          CuratedContentValidator.validateReference(
            collection: CuratedCollectionType.fastingThemes,
            reference: 'Song of Solomon 2:4',
          ),
          isNull,
        );
        expect(
          CuratedContentValidator.validateReference(
            collection: CuratedCollectionType.scriptureCatalog,
            reference: 'In the beginning God created...',
          ),
          isNotNull,
        );
        expect(
          CuratedContentValidator.validateReference(
            collection: CuratedCollectionType.announcements,
            reference: '',
          ),
          isNull,
        );
      },
    );

    test('enforces non-empty audit reasons and editorial bounds', () {
      expect(CuratedContentValidator.validateAuditReason('ok'), isNotNull);
      expect(
        CuratedContentValidator.validateAuditReason(
          'Hid spam request in public circle',
        ),
        isNull,
      );
      expect(CuratedContentValidator.validateTitle('A'), isNotNull);
      expect(CuratedContentValidator.validateTitle('Morning Waiting'), isNull);
      expect(CuratedContentValidator.validateSummary('short'), isNotNull);
      expect(
        CuratedContentValidator.validateSummary(
          'Curated KJV passage for quiet morning prayer.',
        ),
        isNull,
      );
    });
  });

  group('Admin DTO serialization', () {
    test(
      'deserializes dashboard metrics, user summary, report, and audit log',
      () {
        final metrics = AdminDashboardMetrics.fromMap(<String, dynamic>{
          'usersCount': 42,
          'activeCirclesCount': 5,
          'openReportsCount': 2,
          'curatedItemsCount': 14,
          'recentAuditCount': 8,
          'environment': 'dev',
          'generatedAt': '2026-12-08T18:00:00.000Z',
        });
        expect(metrics.usersCount, 42);
        expect(metrics.openReportsCount, 2);

        final user = AdminUserSummary.fromMap(<String, dynamic>{
          'uid': 'u-1',
          'displayName': 'Hannah',
          'email': 'hannah@example.com',
          'role': 'moderator',
          'accountStatus': 'suspended',
        });
        expect(user.role, AdminRole.moderator);
        expect(user.isSuspended, isTrue);

        const item = CuratedContentItem(
          id: 'daily-1',
          collection: CuratedCollectionType.scriptureCatalog,
          title: 'Stillness Before Dawn',
          summary: 'Waiting quietly upon the Lord in morning prayer.',
          published: true,
          scriptureReference: 'Psalm 62:1',
          tag: 'stillness',
        );
        final payload = item.toPayload(
          auditReason: 'Added morning waiting passage',
        );
        expect(payload['translation'], 'KJV');
        expect(payload['collection'], 'scripture_catalog');
        expect(payload['reason'], 'Added morning waiting passage');

        final log = AuditLogEntry.fromMap(<String, dynamic>{
          'logId': 'log-1',
          'actorUid': 'admin-1',
          'actorRole': 'admin',
          'action': 'curated.upsert',
          'targetType': 'scripture_catalog',
          'targetId': 'daily-1',
          'reason': 'Added morning waiting passage',
          'timestamp': '2026-12-08T18:05:00.000Z',
        });
        expect(log.actorRole, AdminRole.admin);
        expect(log.action, 'curated.upsert');
      },
    );
  });
}
