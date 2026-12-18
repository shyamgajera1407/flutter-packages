# local_auth Module

Demonstrates biometric (Face ID / Fingerprint) and device credential authentication using `local_auth` (`^3.0.4`) with `flutter_bloc` (`Cubit`), `get_it`, and `auto_route`.

## Structure

- `service/local_auth_service.dart`: Thin wrapper around `LocalAuthentication` (`isDeviceSupported`, `canCheckBiometrics`, `getAvailableBiometrics`, `authenticate`, `stopAuthentication`).
- `cubit/local_auth_state.dart`: Immutable state tracking capability support, enrolled biometrics, `biometricOnly` toggle, lock/unlocked status, and error details.
- `cubit/local_auth_cubit.dart`: Handles capability checks and authentication prompts, including typed `LocalAuthException` handling.
- `view/local_auth_page.dart`: UI for inspecting biometric support and triggering authentication.
- `local_auth.dart`: Barrel export for the module.

## Platform Setup Already Applied

- **Android**:
  - `android/app/src/main/kotlin/com/example/flutter_package/MainActivity.kt` extends `FlutterFragmentActivity`.
  - `android/app/src/main/AndroidManifest.xml` declares `android.permission.USE_BIOMETRIC`.
- **iOS**:
  - `ios/Runner/Info.plist` includes `NSFaceIDUsageDescription`.
