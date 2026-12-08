import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/app.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';

class _TestAuthRepository implements AuthRepository {
  _TestAuthRepository({QavahAuthUser? initialUser}) : _user = initialUser;

  final _controller = StreamController<QavahAuthUser?>.broadcast();
  QavahAuthUser? _user;
  bool shouldFailSignIn = false;

  @override
  Stream<QavahAuthUser?> authStateChanges() => _controller.stream;

  @override
  QavahAuthUser? get currentUser => _user;

  @override
  Future<QavahAuthUser> registerWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    _user = QavahAuthUser(
      uid: 'uid-new-1',
      email: email.trim(),
      displayName: displayName.trim(),
      emailVerified: false,
      providerIds: const ['password'],
    );
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<QavahAuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (shouldFailSignIn) {
      throw const AuthFailure('Incorrect email or password.');
    }
    _user = QavahAuthUser(
      uid: 'uid-existing-1',
      email: email.trim(),
      displayName: 'Daniel Moyo',
      emailVerified: true,
      providerIds: const ['password'],
    );
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<QavahAuthUser> signInWithGoogle() async {
    _user = const QavahAuthUser(
      uid: 'uid-google-1',
      email: 'google@qavah.app',
      displayName: 'Google Believer',
      emailVerified: true,
      providerIds: ['google.com'],
    );
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> sendEmailVerification() async {}

  @override
  Future<Map<String, Object?>?> verifyUserProfileRead() async => {
    'schemaVersion': 1,
  };

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(null);
  }

  @override
  Future<void> deleteAccount() async => signOut();

  void dispose() {
    unawaited(_controller.close());
  }
}

void main() {
  testWidgets('redirects unauthenticated users to Login and toggles theme', (
    WidgetTester tester,
  ) async {
    final db = QavahDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          qavahDatabaseProvider.overrideWithValue(db),
          firebaseBootstrapProvider.overrideWithValue(
            const FirebaseBootstrapResult(
              environment: QavahEnvironment.dev,
              isConfigured: false,
              usingEmulators: false,
              appCheckActivated: false,
            ),
          ),
        ],
        child: const QavahApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Firebase configuration required'), findsOneWidget);

    final lightCtx = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(lightCtx).scaffoldBackgroundColor,
      QavahColors.light.background,
    );

    await tester.tap(find.byKey(const Key('theme_toggle_button')));
    await tester.pumpAndSettle();

    final darkCtx = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(darkCtx).scaffoldBackgroundColor,
      QavahColors.dark.background,
    );
  });

  testWidgets(
    'navigates 4-tab shell, secondary routes, narrow 320px width, and Drift theme persistence',
    (WidgetTester tester) async {
      final db = QavahDatabase(NativeDatabase.memory());
      final authRepo = _TestAuthRepository(
        initialUser: const QavahAuthUser(
          uid: 'uid-1',
          email: 'daniel@qavah.app',
          displayName: 'Daniel Moyo',
          emailVerified: true,
          providerIds: ['password'],
        ),
      );
      addTearDown(db.close);
      addTearDown(authRepo.dispose);

      // Exercise narrow 320px mobile width & large 1.3x text scaling
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qavahDatabaseProvider.overrideWithValue(db),
            authRepositoryProvider.overrideWithValue(authRepo),
            appVersionProvider.overrideWith((ref) async => '1.0.0 (1)'),
            firebaseBootstrapProvider.overrideWithValue(
              const FirebaseBootstrapResult(
                environment: QavahEnvironment.dev,
                isConfigured: true,
                usingEmulators: true,
                appCheckActivated: false,
              ),
            ),
          ],
          child: const MediaQuery(
            data: MediaQueryData(
              size: Size(320, 720),
              textScaler: TextScaler.linear(1.3),
            ),
            child: QavahApp(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Home empty state visible (no fake progress)
      expect(find.text('Wait upon the Lord'), findsOneWidget);
      expect(find.text('No prayers scheduled yet'), findsOneWidget);

      // Switch to Bible tab
      await tester.tap(find.byKey(const Key('nav_tab_bible')));
      await tester.pumpAndSettle();
      expect(find.text('KJV'), findsOneWidget);

      // Switch to Prayer tab
      await tester.tap(find.byKey(const Key('nav_tab_prayer')));
      await tester.pumpAndSettle();
      expect(find.text('No prayer watches scheduled'), findsOneWidget);

      // Switch to Journal tab
      await tester.tap(find.byKey(const Key('nav_tab_journal')));
      await tester.pumpAndSettle();
      expect(find.text('Private journal'), findsOneWidget);

      // Open Settings and toggle Dark mode (persisted in Drift)
      await tester.tap(find.byKey(const Key('shell_settings_button')));
      await tester.pumpAndSettle();
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('1.0.0 (1)'), findsOneWidget);

      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      final saved = await db.getSettings('local_device');
      expect(saved?.themeMode, 'dark');

      // Navigate back to shell, then open Profile and Sign Out
      await tester.tap(find.byKey(const Key('contextual_back_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('shell_profile_button')));
      await tester.pumpAndSettle();
      expect(find.text('Daniel Moyo'), findsOneWidget);

      await tester.tap(find.byKey(const Key('profile_sign_out_button')));
      await tester.pumpAndSettle();
      expect(find.text('Sign in'), findsOneWidget);
    },
  );
}
