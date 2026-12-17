import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_auth/local_auth.dart';

import '../service/local_auth_service.dart';
import 'local_auth_state.dart';

typedef IsDeviceSupportedFn = Future<bool> Function();
typedef CanCheckBiometricsFn = Future<bool> Function();
typedef GetAvailableBiometricsFn = Future<List<BiometricType>> Function();
typedef AuthenticateFn =
    Future<bool> Function({
      required String localizedReason,
      bool biometricOnly,
    });

/// Manages biometric capability checks and local authentication prompts.
class LocalAuthCubit extends Cubit<LocalAuthState> {
  LocalAuthCubit({
    LocalAuthService? service,
    IsDeviceSupportedFn? isDeviceSupportedFn,
    CanCheckBiometricsFn? canCheckBiometricsFn,
    GetAvailableBiometricsFn? getAvailableBiometricsFn,
    AuthenticateFn? authenticateFn,
  }) : _isDeviceSupported =
           isDeviceSupportedFn ??
           (service ?? LocalAuthService()).isDeviceSupported,
       _canCheckBiometrics =
           canCheckBiometricsFn ??
           (service ?? LocalAuthService()).canCheckBiometrics,
       _getAvailableBiometrics =
           getAvailableBiometricsFn ??
           (service ?? LocalAuthService()).getAvailableBiometrics,
       _authenticate =
           authenticateFn ?? (service ?? LocalAuthService()).authenticate,
       super(const LocalAuthState());

  final IsDeviceSupportedFn _isDeviceSupported;
  final CanCheckBiometricsFn _canCheckBiometrics;
  final GetAvailableBiometricsFn _getAvailableBiometrics;
  final AuthenticateFn _authenticate;

  /// Checks whether device authentication and biometrics are available.
  Future<void> checkCapabilities() async {
    emit(state.copyWith(isChecking: true, clearError: true));
    try {
      final supported = await _isDeviceSupported();
      final canCheck = await _canCheckBiometrics();
      final biometrics = await _getAvailableBiometrics();

      emit(
        state.copyWith(
          isChecking: false,
          isDeviceSupported: supported,
          canCheckBiometrics: canCheck,
          availableBiometrics: List<BiometricType>.unmodifiable(biometrics),
          statusMessage: supported
              ? 'Device supports authentication (${biometrics.length} biometric type(s)).'
              : 'Device authentication is not supported on this device.',
        ),
      );
    } on LocalAuthException catch (e) {
      emit(
        state.copyWith(
          isChecking: false,
          statusMessage: 'Capability check failed.',
          errorMessage: '${e.code.name}: ${e.description ?? 'Unknown error'}',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isChecking: false,
          statusMessage: 'Capability check failed.',
          errorMessage: '$e',
        ),
      );
    }
  }

  /// Toggles whether fallback to device PIN/pattern/passcode is disallowed.
  void setBiometricOnly(bool value) {
    emit(state.copyWith(biometricOnly: value, clearError: true));
  }

  /// Prompts the user to authenticate with biometrics or device credentials.
  Future<void> authenticate({
    String reason = 'Authenticate to unlock the protected demo action.',
  }) async {
    emit(state.copyWith(isAuthenticating: true, clearError: true));
    try {
      final success = await _authenticate(
        localizedReason: reason,
        biometricOnly: state.biometricOnly,
      );
      emit(
        state.copyWith(
          isAuthenticating: false,
          isAuthenticated: success,
          statusMessage: success
              ? 'Authentication succeeded.'
              : 'Authentication was cancelled or failed.',
        ),
      );
    } on LocalAuthException catch (e) {
      emit(
        state.copyWith(
          isAuthenticating: false,
          isAuthenticated: false,
          statusMessage: 'Authentication error (${e.code.name}).',
          errorMessage: e.description ?? e.code.name,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isAuthenticating: false,
          isAuthenticated: false,
          statusMessage: 'Authentication failed.',
          errorMessage: '$e',
        ),
      );
    }
  }

  /// Locks the demo state again so authentication can be re-tested.
  void lock() {
    emit(
      state.copyWith(
        isAuthenticated: false,
        statusMessage: 'Locked. Authenticate again to unlock.',
        clearError: true,
      ),
    );
  }
}
