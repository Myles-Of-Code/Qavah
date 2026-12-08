import 'package:flutter/foundation.dart';

/// Authenticated Qavah user identity independent of Firebase SDK types.
@immutable
class QavahAuthUser {
  const QavahAuthUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.emailVerified,
    required this.providerIds,
  });

  final String uid;
  final String? email;
  final String? displayName;
  final bool emailVerified;
  final List<String> providerIds;
}

/// Safe, user-facing authentication error.
class AuthFailure implements Exception {
  const AuthFailure(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => message;
}
