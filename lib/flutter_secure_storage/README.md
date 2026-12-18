# flutter_secure_storage Module

Demonstrates encrypted key-value storage using `flutter_secure_storage` with `flutter_bloc` (`Cubit`), `get_it`, and `auto_route`.

## Structure

- `service/secure_storage_service.dart`: Thin wrapper around `FlutterSecureStorage` (`write`, `read`, `readAll`, `delete`, `deleteAll`).
- `cubit/secure_storage_state.dart`: Immutable state holding stored entries, busy flag, status text, and validation/error messages.
- `cubit/secure_storage_cubit.dart`: Handles loading, saving, deleting, and clearing encrypted entries.
- `view/secure_storage_page.dart`: UI for adding secret key-value pairs, toggling value masking, deleting individual keys, and clearing all entries.
- `flutter_secure_storage.dart`: Barrel export for the module.

## Platform Notes

- **Android**: Uses EncryptedSharedPreferences / Keystore-backed encryption automatically. Minimum SDK 24 in this project satisfies `flutter_secure_storage`.
- **iOS / macOS**: Uses Keychain Services.
