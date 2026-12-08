import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';
import 'package:qavah_mobile/main.dart';

/// Test-only in-memory repository used strictly inside widget tests.
class _FakeAuthRepository implements AuthRepository {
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
      displayName: 'Test Believer',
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
      email: 'google@example.com',
      displayName: 'Google User',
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
    'email': _user?.email,
  };

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(null);
  }

  @override
  Future<void> deleteAccount() async {
    await signOut();
  }

  void dispose() {
    unawaited(_controller.close());
  }
}

void main() {
  testWidgets('shows calm setup message when Firebase is unconfigured', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const QavahApp(
        bootstrapResult: FirebaseBootstrapResult(
          environment: QavahEnvironment.dev,
          isConfigured: false,
          usingEmulators: false,
          appCheckActivated: false,
        ),
      ),
    );

    expect(find.text('Qavah'), findsOneWidget);
    expect(find.text('Firebase configuration required'), findsOneWidget);

    final lightContext = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(lightContext).scaffoldBackgroundColor,
      const Color(QavahPalette.lightBackground),
    );

    await tester.tap(find.byKey(const Key('theme_toggle_button')));
    await tester.pumpAndSettle();

    final darkContext = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(darkContext).scaffoldBackgroundColor,
      const Color(QavahPalette.darkBackground),
    );
  });

  testWidgets(
    'validates form, signs in, verifies Firestore read, and signs out',
    (WidgetTester tester) async {
      final repo = _FakeAuthRepository();
      addTearDown(repo.dispose);

      await tester.pumpWidget(
        QavahApp(
          bootstrapResult: const FirebaseBootstrapResult(
            environment: QavahEnvironment.dev,
            isConfigured: true,
            usingEmulators: true,
            appCheckActivated: false,
          ),
          authRepository: repo,
        ),
      );

      // Invalid submission shows validation errors
      await tester.tap(find.byKey(const Key('auth_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Enter a valid email address.'), findsOneWidget);

      // Failed sign-in displays error banner
      repo.shouldFailSignIn = true;
      await tester.enterText(
        find.byKey(const Key('auth_email_field')),
        'believer@qavah.app',
      );
      await tester.enterText(
        find.byKey(const Key('auth_password_field')),
        'password123',
      );
      await tester.tap(find.byKey(const Key('auth_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Incorrect email or password.'), findsOneWidget);

      // Successful sign-in transitions to verified session view
      repo.shouldFailSignIn = false;
      await tester.tap(find.byKey(const Key('auth_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Signed in — Phase 2 verified'), findsOneWidget);
      expect(find.textContaining('uid-existing-1'), findsOneWidget);

      // Firestore profile read verification
      await tester.tap(find.byKey(const Key('verify_firestore_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('Firestore read verified'), findsOneWidget);

      // Sign out returns to login form
      await tester.tap(find.byKey(const Key('sign_out_button')));
      await tester.pumpAndSettle();
      expect(find.text('Sign in'), findsOneWidget);
    },
  );

  testWidgets('supports registration and Google Sign-In flows', (
    WidgetTester tester,
  ) async {
    final repo = _FakeAuthRepository();
    addTearDown(repo.dispose);

    await tester.pumpWidget(
      QavahApp(
        bootstrapResult: const FirebaseBootstrapResult(
          environment: QavahEnvironment.dev,
          isConfigured: true,
          usingEmulators: false,
          appCheckActivated: true,
        ),
        authRepository: repo,
      ),
    );

    // Switch to Create account
    await tester.ensureVisible(find.byKey(const Key('auth_mode_toggle')));
    await tester.tap(find.byKey(const Key('auth_mode_toggle')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('auth_name_field')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('auth_name_field')), 'Daniel');
    await tester.enterText(
      find.byKey(const Key('auth_email_field')),
      'daniel@qavah.app',
    );
    await tester.enterText(
      find.byKey(const Key('auth_password_field')),
      'secret123',
    );
    await tester.ensureVisible(find.byKey(const Key('auth_submit_button')));
    await tester.tap(find.byKey(const Key('auth_submit_button')));
    await tester.pumpAndSettle();
    expect(find.text('Signed in — Phase 2 verified'), findsOneWidget);
    expect(find.textContaining('Daniel'), findsOneWidget);

    await tester.tap(find.byKey(const Key('sign_out_button')));
    await tester.pumpAndSettle();

    // Google Sign-In
    await tester.ensureVisible(find.byKey(const Key('auth_google_button')));
    await tester.tap(find.byKey(const Key('auth_google_button')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Google User'), findsOneWidget);
  });
}
