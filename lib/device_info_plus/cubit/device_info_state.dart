import 'package:equatable/equatable.dart';

/// Lifecycle status for [DeviceInfoCubit].
enum DeviceInfoStatus {
  /// Initial idle state before reading device info.
  initial,

  /// Reading platform device details.
  loading,

  /// Device details loaded into [DeviceInfoState.details].
  loaded,

  /// Failed to read device details.
  failure,
}

/// Immutable state managed by [DeviceInfoCubit].
class DeviceInfoState extends Equatable {
  /// Creates a [DeviceInfoState].
  const DeviceInfoState({
    this.status = DeviceInfoStatus.initial,
    this.details = const {},
    this.errorMessage,
  });

  /// Current async status.
  final DeviceInfoStatus status;

  /// Key-value map of device properties.
  final Map<String, String> details;

  /// Optional error message if reading device details failed.
  final String? errorMessage;

  /// Returns a copy of this state with updated fields.
  DeviceInfoState copyWith({
    DeviceInfoStatus? status,
    Map<String, String>? details,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DeviceInfoState(
      status: status ?? this.status,
      details: details ?? this.details,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, details, errorMessage];
}
