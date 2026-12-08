import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:qavah_mobile/features/auth/data/user_profile_repository.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';

/// Application boundary for all authentication operations.
abstract interface class AuthRepository {
  Stream<QavahAuthUser?> authStateChanges();
  QavahAuthUser? get currentUser;

  Future<QavahAuthUser> registerWithEmail({
    required String email,
    required String password,
    required String displayName,
  });

  Future<QavahAuthUser> signInWithEmail({
    required String email,
    required String password,
  });

  Future<QavahAuthUser> signInWithGoogle();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> sendEmailVerification();
  Future<Map<String, Object?>?> verifyUserProfileRead();
  Future<void> signOut();
  Future<void> deleteAccount();
}

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    FirebaseAuth? auth,
    UserProfileRepository? profileRepository,
    FirebaseFunctions? functions,
    FirebaseFirestore? firestore,
    this.googleServerClientId,
  }) : _auth = auth ?? FirebaseAuth.instance,
       _profileRepository =
           profileRepository ?? FirestoreUserProfileRepository(),
       _functions = functions ?? FirebaseFunctions.instance,
       _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final UserProfileRepository _profileRepository;
  final FirebaseFunctions _functions;
  final FirebaseFirestore _firestore;
  final String? googleServerClientId;

  bool _googleInitialized = false;

  @override
  Stream<QavahAuthUser?> authStateChanges() {
    return _auth.userChanges().map(_mapUser);
  }

  @override
  QavahAuthUser? get currentUser => _mapUser(_auth.currentUser);

  @override
  Future<QavahAuthUser> registerWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthFailure('Account could not be created. Please retry.');
      }

      final trimmedName = displayName.trim();
      if (trimmedName.isNotEmpty) {
        await user.updateDisplayName(trimmedName);
        await user.reload();
      }

      final refreshed = _auth.currentUser ?? user;
      final mapped = _mapUser(refreshed)!;
      await _profileRepository.ensureUserProfile(mapped);

      if (!refreshed.emailVerified) {
        try {
          await refreshed.sendEmailVerification();
        } catch (_) {
          // Email verification dispatch is best-effort during registration.
        }
      }

      return mapped;
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendlyAuthError(e), code: e.code);
    }
  }

  @override
  Future<QavahAuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthFailure('Sign-in did not return an account.');
      }
      final mapped = _mapUser(user)!;
      await _profileRepository.ensureUserProfile(mapped);
      return mapped;
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendlyAuthError(e), code: e.code);
    }
  }

  @override
  Future<QavahAuthUser> signInWithGoogle() async {
    try {
      if (!_googleInitialized) {
        await GoogleSignIn.instance.initialize(
          serverClientId:
              googleServerClientId != null && googleServerClientId!.isNotEmpty
              ? googleServerClientId
              : null,
        );
        _googleInitialized = true;
      }

      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw const AuthFailure(
          'Google Sign-In did not provide an identity token. Verify SHA-1 and OAuth configuration.',
        );
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        throw const AuthFailure('Unable to complete Google Sign-In.');
      }
      final mapped = _mapUser(user)!;
      await _profileRepository.ensureUserProfile(mapped);
      return mapped;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const AuthFailure(
          'Google Sign-In was cancelled.',
          code: 'canceled',
        );
      }
      throw AuthFailure(
        'Google Sign-In failed (${e.code.name}). Check SHA-1 and Firebase Google provider settings.',
        code: e.code.name,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendlyAuthError(e), code: e.code);
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendlyAuthError(e), code: e.code);
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw const AuthFailure('You must be signed in to verify your email.');
    }
    try {
      await user.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendlyAuthError(e), code: e.code);
    }
  }

  @override
  Future<Map<String, Object?>?> verifyUserProfileRead() async {
    final user = _auth.currentUser;
    if (user == null) {
      return null;
    }
    return _profileRepository.fetchUserProfile(user.uid);
  }

  @override
  Future<void> signOut() async {
    if (_googleInitialized) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {
        // Ignore Google sign-out cleanup issues if signed in via email/password.
      }
    }
    await _auth.signOut();
  }

  @override
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw const AuthFailure('No signed-in user to delete.');
    }

    try {
      try {
        final callable = _functions.httpsCallable('deleteUserAccountData');
        await callable.call<void>();
      } catch (_) {
        // Fallback when running on Spark free tier prior to deploying Cloud Functions.
        await _firestore.collection('users').doc(user.uid).delete();
      }

      await user.delete();
      await signOut();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendlyAuthError(e), code: e.code);
    }
  }

  QavahAuthUser? _mapUser(User? user) {
    if (user == null) {
      return null;
    }
    return QavahAuthUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      emailVerified: user.emailVerified,
      providerIds: user.providerData
          .map((info) => info.providerId)
          .toList(growable: false),
    );
  }

  String _friendlyAuthError(FirebaseAuthException e) {
    return switch (e.code) {
      'invalid-email' => 'Please enter a valid email address.',
      'user-disabled' => 'This account has been disabled.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'Incorrect email or password.',
      'email-already-in-use' => 'An account already exists for that email.',
      'weak-password' => 'Choose a stronger password (at least 6 characters).',
      'too-many-requests' =>
        'Too many attempts. Please wait a moment and try again.',
      'requires-recent-login' => 'For your security, please sign out and sign back in before deleting your account.',
      'network-request-failed' =>
        'Unable to reach Firebase. Check your internet connection.',
      _ => e.message ?? 'Authentication error (${e.code}).',
    };
  }
}
