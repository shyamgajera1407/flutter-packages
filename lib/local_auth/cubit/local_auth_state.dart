import 'package:equatable/equatable.dart';
import 'package:local_auth/local_auth.dart';

/// Immutable state for the `local_auth` biometric/device authentication screen.
class LocalAuthState extends Equatable {
  const LocalAuthState({
    this.isChecking = false,
    this.isAuthenticating = false,
    this.isDeviceSupported,
    this.canCheckBiometrics,
    this.availableBiometrics = const [],
    this.biometricOnly = false,
    this.isAuthenticated = false,
    this.statusMessage = 'Tap "Check Capabilities" or "Authenticate" to test.',
    this.errorMessage,
  });

  final bool isChecking;
  final bool isAuthenticating;
  final bool? isDeviceSupported;
  final bool? canCheckBiometrics;
  final List<BiometricType> availableBiometrics;
  final bool biometricOnly;
  final bool isAuthenticated;
  final String statusMessage;
  final String? errorMessage;

  LocalAuthState copyWith({
    bool? isChecking,
    bool? isAuthenticating,
    bool? isDeviceSupported,
    bool? canCheckBiometrics,
    List<BiometricType>? availableBiometrics,
    bool? biometricOnly,
    bool? isAuthenticated,
    String? statusMessage,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LocalAuthState(
      isChecking: isChecking ?? this.isChecking,
      isAuthenticating: isAuthenticating ?? this.isAuthenticating,
      isDeviceSupported: isDeviceSupported ?? this.isDeviceSupported,
      canCheckBiometrics: canCheckBiometrics ?? this.canCheckBiometrics,
      availableBiometrics: availableBiometrics ?? this.availableBiometrics,
      biometricOnly: biometricOnly ?? this.biometricOnly,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      statusMessage: statusMessage ?? this.statusMessage,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    isChecking,
    isAuthenticating,
    isDeviceSupported,
    canCheckBiometrics,
    availableBiometrics,
    biometricOnly,
    isAuthenticated,
    statusMessage,
    errorMessage,
  ];
}
