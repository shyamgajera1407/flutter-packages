import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'connectivity_state.dart';

/// Signature for checking current connectivity results.
typedef ConnectivityChecker = Future<List<ConnectivityResult>> Function();

/// Cubit checking device connectivity via `connectivity_plus`.
class ConnectivityCubit extends Cubit<ConnectivityState> {
  /// Creates a [ConnectivityCubit] with an optional [checker] for testing.
  ConnectivityCubit({ConnectivityChecker? checker})
    : _checker = checker ?? (() => Connectivity().checkConnectivity()),
      super(const ConnectivityState());

  final ConnectivityChecker _checker;

  /// Human-readable label for a [ConnectivityResult].
  static String labelFor(ConnectivityResult result) => switch (result) {
    ConnectivityResult.wifi => 'Wi-Fi',
    ConnectivityResult.bluetooth => 'Bluetooth',
    ConnectivityResult.mobile => 'Mobile Data',
    ConnectivityResult.ethernet => 'Ethernet',
    ConnectivityResult.vpn => 'VPN',
    ConnectivityResult.satellite => 'Satellite',
    ConnectivityResult.other => 'Other',
    ConnectivityResult.none => 'Offline',
  };

  /// Checks connectivity, optionally highlighting a specific [target] icon.
  Future<void> checkNow({ConnectivityResult? target}) async {
    emit(
      state.copyWith(
        isChecking: true,
        selectedTarget: target,
        clearTarget: target == null,
      ),
    );

    try {
      final results = await _checker();
      final message = _buildMessage(results, target);
      emit(
        state.copyWith(
          results: results,
          isChecking: false,
          statusMessage: message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isChecking: false,
          statusMessage: 'Check failed: $error',
        ),
      );
    }
  }

  String _buildMessage(
    List<ConnectivityResult> results,
    ConnectivityResult? target,
  ) {
    if (target != null) {
      final connected = results.contains(target);
      final name = labelFor(target);
      return connected ? '$name is Connected' : '$name is Not Connected';
    }

    final active = results
        .where((r) => r != ConnectivityResult.none)
        .map(labelFor)
        .toList();
    if (active.isEmpty) {
      return 'No active connection';
    }
    return 'Connected: ${active.join(', ')}';
  }
}
