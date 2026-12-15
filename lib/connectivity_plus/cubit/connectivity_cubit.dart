import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../models/wifi_details.dart';
import 'connectivity_state.dart';

/// Signature for checking current connectivity results.
typedef ConnectivityChecker = Future<List<ConnectivityResult>> Function();

/// Signature for loading connected Wi-Fi details.
typedef WifiDetailsLoader = Future<WifiDetails> Function();

/// Cubit checking device connectivity via `connectivity_plus` and Wi-Fi info via `network_info_plus`.
class ConnectivityCubit extends Cubit<ConnectivityState> {
  /// Creates a [ConnectivityCubit] with optional overrides for testing.
  ConnectivityCubit({
    ConnectivityChecker? checker,
    WifiDetailsLoader? wifiLoader,
  }) : _checker = checker ?? (() => Connectivity().checkConnectivity()),
       _wifiLoader = wifiLoader ?? _defaultWifiLoader,
       super(const ConnectivityState());

  final ConnectivityChecker _checker;
  final WifiDetailsLoader _wifiLoader;

  static Future<WifiDetails> _defaultWifiLoader() async {
    // Location permission is required on Android 10+ / iOS 13+ for Wi-Fi SSID & BSSID.
    try {
      final locationStatus = await Permission.locationWhenInUse.status;
      if (!locationStatus.isGranted) {
        await Permission.locationWhenInUse.request();
      }
    } catch (_) {
      // Desktop/web targets may not implement location permission handler.
    }

    final networkInfo = NetworkInfo();
    final rawName = await _safeRead(networkInfo.getWifiName);
    final name = _cleanSsid(rawName);
    final bssid = await _safeRead(networkInfo.getWifiBSSID);
    final ip = await _safeRead(networkInfo.getWifiIP);
    final ipv6 = await _safeRead(networkInfo.getWifiIPv6);
    final gateway = await _safeRead(networkInfo.getWifiGatewayIP);
    final submask = await _safeRead(networkInfo.getWifiSubmask);
    final broadcast = await _safeRead(networkInfo.getWifiBroadcast);

    return WifiDetails(
      name: name,
      bssid: bssid,
      ip: ip,
      ipv6: ipv6,
      gateway: gateway,
      submask: submask,
      broadcast: broadcast,
    );
  }

  static Future<String?> _safeRead(Future<String?> Function() reader) async {
    try {
      return await reader();
    } catch (_) {
      return null;
    }
  }

  static String? _cleanSsid(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.length >= 2 &&
        trimmed.startsWith('"') &&
        trimmed.endsWith('"')) {
      return trimmed.substring(1, trimmed.length - 1);
    }
    return trimmed;
  }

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

  /// Checks connectivity and loads [WifiDetails] when Wi-Fi is connected.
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
      final wifiConnected = results.contains(ConnectivityResult.wifi);
      final wifiDetails = wifiConnected ? await _wifiLoader() : null;

      emit(
        state.copyWith(
          results: results,
          wifiDetails: wifiDetails,
          clearWifiDetails: !wifiConnected,
          isChecking: false,
          statusMessage: message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isChecking: false,
          clearWifiDetails: true,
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
