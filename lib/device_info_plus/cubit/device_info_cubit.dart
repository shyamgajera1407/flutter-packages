import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'device_info_state.dart';

/// Callback signature for loading platform device details.
typedef DeviceInfoLoader = Future<Map<String, String>> Function();

/// Cubit loading platform device details via `device_info_plus`.
class DeviceInfoCubit extends Cubit<DeviceInfoState> {
  /// Creates a [DeviceInfoCubit] with an optional [loader] for testing.
  DeviceInfoCubit({DeviceInfoLoader? loader})
    : _loader = loader ?? _defaultLoader,
      super(const DeviceInfoState());

  final DeviceInfoLoader _loader;

  static Future<Map<String, String>> _defaultLoader() async {
    final info = await DeviceInfoPlugin().deviceInfo;
    return info.data.map(
      (key, value) => MapEntry(key, value?.toString() ?? '-'),
    );
  }

  /// Reads device details and updates [DeviceInfoState.details].
  Future<void> loadDeviceInfo() async {
    emit(state.copyWith(status: DeviceInfoStatus.loading, clearError: true));
    try {
      final details = await _loader();
      emit(
        state.copyWith(
          status: DeviceInfoStatus.loaded,
          details: details,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: DeviceInfoStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
