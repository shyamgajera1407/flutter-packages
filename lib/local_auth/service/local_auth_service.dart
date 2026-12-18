import 'package:local_auth/local_auth.dart';

/// Service wrapper around [LocalAuthentication] for device/biometric checks.
class LocalAuthService {
  LocalAuthService({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  /// Checks whether device authentication (biometrics or PIN/pattern/passcode) is supported.
  Future<bool> isDeviceSupported() => _auth.isDeviceSupported();

  /// Checks whether biometric hardware is available and usable.
  Future<bool> canCheckBiometrics() => _auth.canCheckBiometrics;

  /// Lists enrolled biometric modalities (e.g. fingerprint, face, strong/weak).
  Future<List<BiometricType>> getAvailableBiometrics() {
    return _auth.getAvailableBiometrics();
  }

  /// Triggers an authentication prompt with [localizedReason].
  Future<bool> authenticate({
    required String localizedReason,
    bool biometricOnly = false,
  }) {
    return _auth.authenticate(
      localizedReason: localizedReason,
      biometricOnly: biometricOnly,
      persistAcrossBackgrounding: true,
    );
  }

  /// Cancels an active authentication prompt if supported by the platform.
  Future<bool> stopAuthentication() => _auth.stopAuthentication();
}
