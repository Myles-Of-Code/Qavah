import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:qavah_core/qavah_core.dart';

/// Result of initializing Firebase services for the active environment.
@immutable
class FirebaseBootstrapResult {
  const FirebaseBootstrapResult({
    required this.environment,
    required this.isConfigured,
    required this.usingEmulators,
    required this.appCheckActivated,
    this.errorMessage,
  });

  final QavahEnvironment environment;
  final bool isConfigured;
  final bool usingEmulators;
  final bool appCheckActivated;
  final String? errorMessage;
}

/// Centralizes Firebase SDK initialization, local emulator wiring, and App Check
/// activation so feature UI screens never touch Firebase setup directly.
abstract final class FirebaseBootstrap {
  static Future<FirebaseBootstrapResult> initialize({
    required QavahEnvironment environment,
    bool useEmulators = false,
    String? emulatorHostOverride,
    FirebaseOptions? options,
  }) async {
    try {
      if (Firebase.apps.isEmpty) {
        if (options != null) {
          await Firebase.initializeApp(options: options);
        } else {
          await Firebase.initializeApp();
        }
      }
    } catch (error) {
      return FirebaseBootstrapResult(
        environment: environment,
        isConfigured: false,
        usingEmulators: useEmulators,
        appCheckActivated: false,
        errorMessage:
            'Firebase is not yet configured for this build. '
            'Follow docs/setup/firebase-setup.md to connect qavah-${environment.key}. '
            'Details: $error',
      );
    }

    if (useEmulators) {
      final host = emulatorHostOverride ?? _defaultEmulatorHost();
      await FirebaseAuth.instance.useAuthEmulator(host, 9099);
      FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
      await FirebaseStorage.instance.useStorageEmulator(host, 9199);
      FirebaseFunctions.instance.useFunctionsEmulator(host, 5001);

      return FirebaseBootstrapResult(
        environment: environment,
        isConfigured: true,
        usingEmulators: true,
        appCheckActivated: false,
      );
    }

    var appCheckActivated = false;
    try {
      await FirebaseAppCheck.instance.activate(
        providerAndroid: kDebugMode
            ? const AndroidDebugProvider()
            : const AndroidPlayIntegrityProvider(),
      );
      appCheckActivated = true;
    } catch (_) {
      // App Check activation failure is non-fatal during early dev monitoring.
      appCheckActivated = false;
    }

    return FirebaseBootstrapResult(
      environment: environment,
      isConfigured: true,
      usingEmulators: false,
      appCheckActivated: appCheckActivated,
    );
  }

  static String _defaultEmulatorHost() {
    if (!kIsWeb && Platform.isAndroid) {
      // Android Emulator maps host loopback 127.0.0.1 to 10.0.2.2.
      return '10.0.2.2';
    }
    return '127.0.0.1';
  }
}
