import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_admin/app/admin_providers.dart';
import 'package:qavah_admin/core/auth/admin_auth_service.dart';
import 'package:qavah_admin/data/admin_repository.dart';
import 'package:qavah_admin/main.dart';
import 'package:qavah_core/qavah_core.dart';

class _FakeAdminAuthService implements AdminAuthService {
  _FakeAdminAuthService(this._session);

  final StreamController<AdminSession> _controller =
      StreamController<AdminSession>.broadcast();
  AdminSession _session;

  @override
  AdminSession get currentSession => _session;

  @override
  Stream<AdminSession> watchSession() async* {
    yield _session;
    yield* _controller.stream;
  }

  void setSession(AdminSession next) {
    _session = next;
    _controller.add(next);
  }

  @override
  Future<AdminSession> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (email == 'member@example.com') {
      setSession(
        const AdminSession.unauthorized(
          uid: 'u-member',
          email: 'member@example.com',
        ),
      );
      return _session;
    }
    setSession(
      AdminSession(
        status: AdminAuthStatus.authorized,
        uid: 'admin-1',
        email: email,
        displayName: 'Lead Admin',
        role: AdminRole.admin,
      ),
    );
    return _session;
  }

  @override
  Future<AdminSession> signInWithGoogle() async => _session;

  @override
  Future<void> signOut() async {
    setSession(const AdminSession.unauthenticated());
  }

  void dispose() => _controller.close();
}

class _FakeAdminRepository implements AdminRepository {
  final List<AdminUserSummary> users = [
    AdminUserSummary(
      uid: 'admin-1',
      displayName: 'Lead Admin',
      email: 'admin@qavah.app',
      role: AdminRole.admin,
      accountStatus: 'active',
      createdAt: DateTime.utc(2026, 11, 1),
    ),
    AdminUserSummary(
      uid: 'u-200',
      displayName: 'Daniel M.',
      email: 'daniel@example.com',
      role: AdminRole.user,
      accountStatus: 'active',
      createdAt: DateTime.utc(2026, 12, 1),
    ),
  ];

  final List<CommunityReportItem> reports = [
    CommunityReportItem(
      reportId: 'rep-1',
      circleId: 'circle-pub-1',
      requestId: 'req-99',
      reason: 'Off-topic commercial solicitation',
      status: 'open',
      reporterUid: 'u-300',
      requestExcerpt: 'Buy discounted products at example.invalid',
      requestHidden: false,
      isAnonymousRequest: true,
      createdAt: DateTime.utc(2026, 12, 8, 12, 0),
    ),
  ];

  final List<CuratedContentItem> curated = [
    const CuratedContentItem(
      id: 'daily-1',
      collection: CuratedCollectionType.scriptureCatalog,
      title: 'Morning Stillness',
      summary: 'Wait quietly upon the Lord before the day begins.',
      published: true,
      scriptureReference: 'Psalm 62:1',
      orderIndex: 0,
    ),
  ];

  final List<AuditLogEntry> logs = [
    AuditLogEntry(
      logId: 'log-0',
      actorUid: 'admin-1',
      actorRole: AdminRole.admin,
      action: 'curated.upsert',
      targetType: 'scripture_catalog',
      targetId: 'daily-1',
      reason: 'Published initial daily passage reference',
      timestamp: DateTime.utc(2026, 12, 8, 10, 0),
    ),
  ];

  @override
  Future<AdminDashboardMetrics> getDashboardMetrics() async {
    return AdminDashboardMetrics(
      usersCount: users.length,
      activeCirclesCount: 4,
      openReportsCount: reports.where((r) => r.isOpen).length,
      curatedItemsCount: curated.length,
      recentAuditCount: logs.length,
      environment: 'dev',
      generatedAt: DateTime.utc(2026, 12, 8, 18, 0),
    );
  }

  @override
  Future<List<AdminUserSummary>> listUsers({
    String query = '',
    int limit = 50,
  }) async {
    final q = query.toLowerCase();
    return users
        .where(
          (u) =>
              q.isEmpty ||
              u.displayName.toLowerCase().contains(q) ||
              u.email.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Future<void> setUserStatus({
    required String targetUid,
    required bool suspended,
    required String reason,
  }) async {
    final idx = users.indexWhere((u) => u.uid == targetUid);
    if (idx >= 0) {
      final old = users[idx];
      users[idx] = AdminUserSummary(
        uid: old.uid,
        displayName: old.displayName,
        email: old.email,
        role: old.role,
        accountStatus: suspended ? 'suspended' : 'active',
        createdAt: old.createdAt,
      );
      logs.insert(
        0,
        AuditLogEntry(
          logId: 'log-${logs.length}',
          actorUid: 'admin-1',
          actorRole: AdminRole.admin,
          action: suspended ? 'user.suspend' : 'user.unsuspend',
          targetType: 'user',
          targetId: targetUid,
          reason: reason,
          timestamp: DateTime.utc(2026, 12, 8, 18, 30),
        ),
      );
    }
  }

  @override
  Future<void> setUserRole({
    required String targetUid,
    required AdminRole role,
    required String reason,
  }) async {
    final idx = users.indexWhere((u) => u.uid == targetUid);
    if (idx >= 0) {
      final old = users[idx];
      users[idx] = AdminUserSummary(
        uid: old.uid,
        displayName: old.displayName,
        email: old.email,
        role: role,
        accountStatus: old.accountStatus,
        createdAt: old.createdAt,
      );
    }
  }

  @override
  Future<List<CommunityReportItem>> listReports({
    String? status,
    int limit = 50,
  }) async {
    if (status == null) return List.of(reports);
    return reports.where((r) => r.status == status).toList();
  }

  @override
  Future<void> resolveReport({
    required String reportId,
    required String action,
    required String reason,
  }) async {
    final idx = reports.indexWhere((r) => r.reportId == reportId);
    if (idx >= 0) {
      final old = reports[idx];
      reports[idx] = CommunityReportItem(
        reportId: old.reportId,
        circleId: old.circleId,
        requestId: old.requestId,
        reason: old.reason,
        status: action == 'dismiss' ? 'dismissed' : 'resolved',
        reporterUid: old.reporterUid,
        requestExcerpt: old.requestExcerpt,
        requestHidden: action == 'hide_request',
        isAnonymousRequest: old.isAnonymousRequest,
        createdAt: old.createdAt,
        resolutionAction: action,
        resolutionNote: reason,
      );
      logs.insert(
        0,
        AuditLogEntry(
          logId: 'log-${logs.length}',
          actorUid: 'admin-1',
          actorRole: AdminRole.admin,
          action: action == 'hide_request'
              ? 'moderation.hide_request'
              : 'moderation.dismiss_report',
          targetType: 'community_report',
          targetId: reportId,
          reason: reason,
          timestamp: DateTime.utc(2026, 12, 8, 18, 35),
        ),
      );
    }
  }

  @override
  Future<List<CuratedContentItem>> listCuratedContent(
    CuratedCollectionType collection,
  ) async {
    return curated.where((c) => c.collection == collection).toList();
  }

  @override
  Future<String> upsertCuratedContent({
    required CuratedContentItem item,
    required String reason,
  }) async {
    final id = item.id.isEmpty ? 'curated-${curated.length + 1}' : item.id;
    curated.add(
      CuratedContentItem(
        id: id,
        collection: item.collection,
        title: item.title,
        summary: item.summary,
        published: item.published,
        scriptureReference: item.scriptureReference,
        orderIndex: item.orderIndex,
      ),
    );
    logs.insert(
      0,
      AuditLogEntry(
        logId: 'log-${logs.length}',
        actorUid: 'admin-1',
        actorRole: AdminRole.admin,
        action: 'curated.upsert',
        targetType: item.collection.collectionId,
        targetId: id,
        reason: reason,
        timestamp: DateTime.utc(2026, 12, 8, 18, 40),
      ),
    );
    return id;
  }

  @override
  Future<void> deleteCuratedContent({
    required CuratedCollectionType collection,
    required String id,
    required String reason,
  }) async {
    curated.removeWhere((c) => c.id == id);
  }

  @override
  Future<List<AuditLogEntry>> listAuditLogs({
    String? action,
    String? actorUid,
    int limit = 50,
  }) async {
    if (action == null) return List.of(logs);
    return logs.where((l) => l.action == action).toList();
  }
}

void main() {
  testWidgets(
    'redirects unauthenticated user to Login and blocks non-privileged accounts',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final auth = _FakeAdminAuthService(const AdminSession.unauthenticated());
      final repo = _FakeAdminRepository();
      addTearDown(auth.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            adminAuthServiceProvider.overrideWithValue(auth),
            adminRepositoryProvider.overrideWithValue(repo),
          ],
          child: const QavahAdminApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Administrative Web Panel'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('admin_login_email')),
        'member@example.com',
      );
      await tester.enterText(
        find.byKey(const Key('admin_login_password')),
        'secret123',
      );
      await tester.tap(find.byKey(const Key('admin_login_submit')));
      await tester.pumpAndSettle();

      expect(find.text('ACCESS DENIED'), findsOneWidget);
      expect(
        find.text('Administrator or Moderator role required'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'moderator session hides admin-only Users & Audit Logs and makes Curated Content read-only',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final auth = _FakeAdminAuthService(
        const AdminSession(
          status: AdminAuthStatus.authorized,
          uid: 'mod-1',
          email: 'mod@qavah.app',
          displayName: 'Grace Mod',
          role: AdminRole.moderator,
        ),
      );
      final repo = _FakeAdminRepository();
      addTearDown(auth.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            adminAuthServiceProvider.overrideWithValue(auth),
            adminRepositoryProvider.overrideWithValue(repo),
          ],
          child: const QavahAdminApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Dashboard'), findsWidgets);
      expect(find.text('Moderation'), findsWidgets);
      expect(find.text('Curated Content'), findsWidgets);
      expect(find.text('Users'), findsNothing);
      expect(find.text('Audit Logs'), findsNothing);

      // Navigate to Curated Content: moderators cannot see "New Entry"
      await tester.tap(find.text('Curated Content').first);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('curated_new_button')), findsNothing);
      expect(
        find.textContaining('Moderator role: read-only view'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'admin end-to-end workflow: Dashboard, Users suspend, Moderation hide, Curated Content add, Audit Logs',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final auth = _FakeAdminAuthService(
        const AdminSession(
          status: AdminAuthStatus.authorized,
          uid: 'admin-1',
          email: 'admin@qavah.app',
          displayName: 'Lead Admin',
          role: AdminRole.admin,
        ),
      );
      final repo = _FakeAdminRepository();
      addTearDown(auth.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            adminAuthServiceProvider.overrideWithValue(auth),
            adminRepositoryProvider.overrideWithValue(repo),
          ],
          child: const QavahAdminApp(),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Dashboard live metrics
      expect(find.byKey(const Key('metric_users')), findsOneWidget);
      expect(find.byKey(const Key('metric_reports')), findsOneWidget);
      expect(find.text('Zero Private Spiritual Data Access'), findsOneWidget);

      // 2. Users -> suspend u-200 with mandatory audit reason
      await tester.tap(find.text('Users').first);
      await tester.pumpAndSettle();
      expect(find.text('Daniel M.'), findsOneWidget);
      expect(
        find.textContaining('Private journals, mood check-ins'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('user_suspend_btn_u-200')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('audit_reason_input')),
        'Confirmed repeated spam links in public Prayer Circle',
      );
      await tester.tap(find.byKey(const Key('audit_reason_confirm')));
      await tester.pumpAndSettle();
      expect(find.text('SUSPENDED'), findsOneWidget);

      // 3. Moderation -> hide reported request
      await tester.tap(find.text('Moderation').first);
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Off-topic commercial solicitation'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('moderation_hide_rep-1')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('moderation_reason_input')),
        'Hidden commercial spam link',
      );
      await tester.tap(find.byKey(const Key('moderation_confirm_button')));
      await tester.pumpAndSettle();
      expect(find.text('No open community reports right now.'), findsOneWidget);

      // 4. Curated Content -> add canonical KJV Daily Passage
      await tester.tap(find.text('Curated Content').first);
      await tester.pumpAndSettle();
      expect(
        find.textContaining('KJV 1769 Scripture Text is Immutable'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('curated_new_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('curated_title_input')),
        'Evening Peace',
      );
      await tester.enterText(
        find.byKey(const Key('curated_ref_input')),
        'Psalm 4:8',
      );
      await tester.enterText(
        find.byKey(const Key('curated_summary_input')),
        'Resting in peace and safety under God’s faithful watch.',
      );
      await tester.enterText(
        find.byKey(const Key('curated_reason_input')),
        'Added evening resting passage for curated rotation',
      );
      await tester.tap(find.byKey(const Key('curated_save_button')));
      await tester.pumpAndSettle();
      expect(find.text('Evening Peace'), findsOneWidget);
      expect(find.text('PSALM 4:8 (KJV)'), findsOneWidget);

      // 5. Audit Logs -> verify all 3 audited actions appear in immutable ledger
      await tester.tap(find.text('Audit Logs').first);
      await tester.pumpAndSettle();
      expect(find.text('Immutable Audit Logs'), findsOneWidget);
      expect(find.text('CURATED.UPSERT'), findsWidgets);
      expect(find.text('MODERATION.HIDE_REQUEST'), findsOneWidget);
      expect(find.text('USER.SUSPEND'), findsOneWidget);
    },
  );
}
