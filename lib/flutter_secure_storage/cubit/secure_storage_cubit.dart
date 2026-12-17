import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/secure_storage_service.dart';
import 'secure_storage_state.dart';

typedef SecureReadAllFn = Future<Map<String, String>> Function();
typedef SecureWriteFn =
    Future<void> Function({required String key, required String value});
typedef SecureDeleteFn = Future<void> Function({required String key});
typedef SecureDeleteAllFn = Future<void> Function();

/// Manages encrypted key-value entries via [SecureStorageService].
class SecureStorageCubit extends Cubit<SecureStorageState> {
  SecureStorageCubit({
    SecureStorageService? service,
    SecureReadAllFn? readAllFn,
    SecureWriteFn? writeFn,
    SecureDeleteFn? deleteFn,
    SecureDeleteAllFn? deleteAllFn,
  }) : _readAll = readAllFn ?? (service ?? SecureStorageService()).readAll,
       _write = writeFn ?? (service ?? SecureStorageService()).write,
       _delete = deleteFn ?? (service ?? SecureStorageService()).delete,
       _deleteAll =
           deleteAllFn ?? (service ?? SecureStorageService()).deleteAll,
       super(const SecureStorageState());

  final SecureReadAllFn _readAll;
  final SecureWriteFn _write;
  final SecureDeleteFn _delete;
  final SecureDeleteAllFn _deleteAll;

  /// Loads all saved key-value pairs from secure storage.
  Future<void> loadEntries() async {
    emit(state.copyWith(isBusy: true, clearError: true));
    try {
      final entries = await _readAll();
      emit(
        state.copyWith(
          entries: Map<String, String>.unmodifiable(entries),
          isBusy: false,
          statusMessage: entries.isEmpty
              ? 'No encrypted keys saved yet.'
              : 'Loaded ${entries.length} encrypted key(s).',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Failed to load secure entries.',
          errorMessage: '$e',
        ),
      );
    }
  }

  /// Validates and stores a key-value pair in secure storage.
  Future<void> saveEntry({required String key, required String value}) async {
    final trimmedKey = key.trim();
    if (trimmedKey.isEmpty) {
      emit(state.copyWith(errorMessage: 'Please enter a non-empty key.'));
      return;
    }
    if (value.isEmpty) {
      emit(state.copyWith(errorMessage: 'Please enter a value to encrypt.'));
      return;
    }

    emit(state.copyWith(isBusy: true, clearError: true));
    try {
      await _write(key: trimmedKey, value: value);
      final updated = await _readAll();
      emit(
        state.copyWith(
          entries: Map<String, String>.unmodifiable(updated),
          isBusy: false,
          statusMessage: 'Saved "$trimmedKey" in secure storage.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Failed to save "$trimmedKey".',
          errorMessage: '$e',
        ),
      );
    }
  }

  /// Deletes a single entry by [key].
  Future<void> deleteEntry(String key) async {
    emit(state.copyWith(isBusy: true, clearError: true));
    try {
      await _delete(key: key);
      final updated = await _readAll();
      emit(
        state.copyWith(
          entries: Map<String, String>.unmodifiable(updated),
          isBusy: false,
          statusMessage: 'Deleted "$key" from secure storage.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Failed to delete "$key".',
          errorMessage: '$e',
        ),
      );
    }
  }

  /// Clears all entries stored in secure storage.
  Future<void> clearAll() async {
    emit(state.copyWith(isBusy: true, clearError: true));
    try {
      await _deleteAll();
      emit(
        state.copyWith(
          entries: const {},
          isBusy: false,
          statusMessage: 'Cleared all encrypted entries.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Failed to clear secure storage.',
          errorMessage: '$e',
        ),
      );
    }
  }
}
