import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';

import '../models/wifi_details.dart';

/// Immutable state managed by [ConnectivityCubit].
class ConnectivityState extends Equatable {
  /// Creates a [ConnectivityState].
  const ConnectivityState({
    this.results = const [],
    this.selectedTarget,
    this.wifiDetails,
    this.isChecking = false,
    this.statusMessage = 'Tap an icon below to check connectivity.',
  });

  /// Active connectivity types returned by `connectivity_plus`.
  final List<ConnectivityResult> results;

  /// Optional specific [ConnectivityResult] tapped by the user.
  final ConnectivityResult? selectedTarget;

  /// Connected Wi-Fi details when Wi-Fi is active.
  final WifiDetails? wifiDetails;

  /// Whether a connectivity check is currently running.
  final bool isChecking;

  /// Human-readable status summary.
  final String statusMessage;

  /// Whether [type] is currently active in [results].
  bool isActive(ConnectivityResult type) => results.contains(type);

  /// Returns a copy of this state with updated fields.
  ConnectivityState copyWith({
    List<ConnectivityResult>? results,
    ConnectivityResult? selectedTarget,
    bool clearTarget = false,
    WifiDetails? wifiDetails,
    bool clearWifiDetails = false,
    bool? isChecking,
    String? statusMessage,
  }) {
    return ConnectivityState(
      results: results ?? this.results,
      selectedTarget: clearTarget
          ? null
          : (selectedTarget ?? this.selectedTarget),
      wifiDetails: clearWifiDetails ? null : (wifiDetails ?? this.wifiDetails),
      isChecking: isChecking ?? this.isChecking,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  List<Object?> get props => [
    results,
    selectedTarget,
    wifiDetails,
    isChecking,
    statusMessage,
  ];
}
