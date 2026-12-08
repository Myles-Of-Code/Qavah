import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

/// Web Firebase configuration read exclusively from compile-time `--dart-define`
/// values so no project API keys are committed to source control.
class AdminFirebaseBootstrap {
  AdminFirebaseBootstrap._();

  static const String _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const String _appId = String.fromEnvironment(
    'FIREBASE_APP_ID',
    defaultValue: '1:921786766178:web:b805202b5760b8851d923b',
  );
  static const String _messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
    defaultValue: '921786766178',
  );
  static const String _projectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: 'qavah-dev-coretech',
  );
  static const String _authDomain = String.fromEnvironment(
    'FIREBASE_AUTH_DOMAIN',
    defaultValue: 'qavah-dev-coretech.firebaseapp.com',
  );
  static const String _storageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
    defaultValue: 'qavah-dev-coretech.firebasestorage.app',
  );
  static const bool useEmulator = bool.fromEnvironment('USE_FIREBASE_EMULATOR');
  static const String environmentName = String.fromEnvironment(
    'QAVAH_ENV',
    defaultValue: 'dev',
  );

  static bool get isConfigured => _apiKey.isNotEmpty || useEmulator;

  static Future<bool> initialize() async {
    if (!isConfigured) {
      return false;
    }
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: FirebaseOptions(
          apiKey: _apiKey.isNotEmpty ? _apiKey : 'demo-emulator-api-key',
          appId: _appId,
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
          authDomain: _authDomain,
          storageBucket: _storageBucket,
        ),
      );
    }
    if (useEmulator) {
      await FirebaseAuth.instance.useAuthEmulator('127.0.0.1', 9099);
      FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 8080);
      FirebaseFunctions.instanceFor(region: 'us-central1')
          .useFunctionsEmulator('127.0.0.1', 5001);
    }
    return true;
  }
}
