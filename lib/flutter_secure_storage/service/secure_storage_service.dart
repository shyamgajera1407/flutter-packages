import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service wrapper around [FlutterSecureStorage] for encrypted key-value CRUD.
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  /// Writes or updates an encrypted [value] under [key].
  Future<void> write({required String key, required String value}) {
    return _storage.write(key: key, value: value);
  }

  /// Reads a single encrypted value by [key], or null if not found.
  Future<String?> read({required String key}) {
    return _storage.read(key: key);
  }

  /// Reads all stored encrypted key-value pairs.
  Future<Map<String, String>> readAll() {
    return _storage.readAll();
  }

  /// Deletes the entry for [key].
  Future<void> delete({required String key}) {
    return _storage.delete(key: key);
  }

  /// Deletes every entry managed by [FlutterSecureStorage].
  Future<void> deleteAll() {
    return _storage.deleteAll();
  }
}
