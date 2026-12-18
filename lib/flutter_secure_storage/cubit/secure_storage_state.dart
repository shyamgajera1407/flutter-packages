import 'package:equatable/equatable.dart';

/// Immutable state for the `flutter_secure_storage` demo screen.
class SecureStorageState extends Equatable {
  const SecureStorageState({
    this.entries = const {},
    this.isBusy = false,
    this.statusMessage = 'Ready to store encrypted key-value pairs.',
    this.errorMessage,
  });

  final Map<String, String> entries;
  final bool isBusy;
  final String statusMessage;
  final String? errorMessage;

  SecureStorageState copyWith({
    Map<String, String>? entries,
    bool? isBusy,
    String? statusMessage,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SecureStorageState(
      entries: entries ?? this.entries,
      isBusy: isBusy ?? this.isBusy,
      statusMessage: statusMessage ?? this.statusMessage,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [entries, isBusy, statusMessage, errorMessage];
}
