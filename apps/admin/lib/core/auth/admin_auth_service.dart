import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:qavah_core/qavah_core.dart';

/// Represents the current server-verified authentication & RBAC state.
enum AdminAuthStatus { loading, unauthenticated, unauthorized, authorized }

class AdminSession {
  const AdminSession({
    required this.status,
    this.uid,
    this.email,
    this.displayName,
    this.role = AdminRole.user,
    this.message,
  });

  const AdminSession.loading() : this(status: AdminAuthStatus.loading);
  const AdminSession.unauthenticated({String? message})
    : this(status: AdminAuthStatus.unauthenticated, message: message);
  const AdminSession.unauthorized({
    required String uid,
    String? email,
    String? message,
  }) : this(
         status: AdminAuthStatus.unauthorized,
         uid: uid,
         email: email,
         role: AdminRole.user,
         message: message ?? 'This account does not hold a server-verified Administrator or Moderator claim.',
       );

  final AdminAuthStatus status;
  final String? uid;
  final String? email;
  final String? displayName;
  final AdminRole role;
  final String? message;

  bool get isAuthorized =>
      status == AdminAuthStatus.authorized && role.isPrivileged;
}

abstract class AdminAuthService {
  Stream<AdminSession> watchSession();
  AdminSession get currentSession;

  Future<AdminSession> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<AdminSession> signInWithGoogle();
  Future<void> signOut();
}

/// Production Firebase Auth service verifying custom claims from the server ID token.
class FirebaseAdminAuthService implements AdminAuthService {
  FirebaseAdminAuthService({FirebaseAuth? auth, bool firebaseReady = true})
    : _auth = firebaseReady ? (auth ?? FirebaseAuth.instance) : null,
      _controller = StreamController<AdminSession>.broadcast() {
    if (_auth == null) {
      _current = const AdminSession.unauthenticated(
        message: 'Firebase Web runtime config not provided. Pass --dart-define=FIREBASE_API_KEY=... or --dart-define=USE_FIREBASE_EMULATOR=true.',
      );
      return;
    }
    _subscription = _auth.idTokenChanges().listen(_handleUserChange);
  }

  final FirebaseAuth? _auth;
  final StreamController<AdminSession> _controller;
  StreamSubscription<User?>? _subscription;
  AdminSession _current = const AdminSession.loading();

  @override
  AdminSession get currentSession => _current;

  @override
  Stream<AdminSession> watchSession() async* {
    yield _current;
    yield* _controller.stream;
  }

  Future<void> _handleUserChange(User? user) async {
    if (user == null) {
      _emit(const AdminSession.unauthenticated());
      return;
    }
    try {
      final tokenResult = await user.getIdTokenResult(true);
      final role = AdminRole.fromClaim(tokenResult.claims?['role']);
      if (!role.isPrivileged) {
        final denied = AdminSession.unauthorized(
          uid: user.uid,
          email: user.email,
        );
        await _auth?.signOut();
        _emit(denied);
        return;
      }
      _emit(
        AdminSession(
          status: AdminAuthStatus.authorized,
          uid: user.uid,
          email: user.email ?? '',
          displayName: user.displayName ?? user.email ?? 'Administrator',
          role: role,
        ),
      );
    } catch (e) {
      _emit(
        AdminSession.unauthenticated(
          message: 'Unable to verify server custom claims: $e',
        ),
      );
    }
  }

  void _emit(AdminSession session) {
    _current = session;
    if (!_controller.isClosed) {
      _controller.add(session);
    }
  }

  @override
  Future<AdminSession> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final auth = _auth;
    if (auth == null) {
      return _current;
    }
    final cred = await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await _handleUserChange(cred.user);
    return _current;
  }

  @override
  Future<AdminSession> signInWithGoogle() async {
    final auth = _auth;
    if (auth == null) {
      return _current;
    }
    final provider = GoogleAuthProvider();
    final cred = await auth.signInWithPopup(provider);
    await _handleUserChange(cred.user);
    return _current;
  }

  @override
  Future<void> signOut() async {
    await _auth?.signOut();
    _emit(const AdminSession.unauthenticated());
  }

  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}
