import 'package:flutter/foundation.dart';
import 'package:local_auth/local_auth.dart';

/// Native Android BiometricPrompt / device credential service protecting the
/// Private Journal when the user opts into biometric locking.
abstract interface class BiometricLockService {
  Future<bool> isDeviceAuthAvailable();
  Future<bool> authenticate({required String reason});
}

class LocalAuthBiometricService implements BiometricLockService {
  LocalAuthBiometricService({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<bool> isDeviceAuthAvailable() async {
    if (kIsWeb) return false;
    try {
      final supported = await _auth.isDeviceSupported();
      if (!supported) return false;
      final canBiometric = await _auth.canCheckBiometrics;
      final available = await _auth.getAvailableBiometrics();
      return canBiometric || available.isNotEmpty || supported;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> authenticate({required String reason}) async {
    if (kIsWeb) return false;
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: false, // Allows fingerprint, face, or device PIN/pattern
        persistAcrossBackgrounding: true,
      );
    } catch (_) {
      return false;
    }
  }
}
