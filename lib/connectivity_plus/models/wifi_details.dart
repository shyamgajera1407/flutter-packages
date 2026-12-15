import 'package:equatable/equatable.dart';

/// Connected Wi-Fi details collected via `network_info_plus`.
class WifiDetails extends Equatable {
  /// Creates a [WifiDetails] snapshot.
  const WifiDetails({
    this.name,
    this.bssid,
    this.ip,
    this.ipv6,
    this.gateway,
    this.submask,
    this.broadcast,
    this.passwordNote =
        'Restricted by OS (Android/iOS do not expose saved Wi-Fi passwords)',
  });

  /// Connected Wi-Fi SSID (network name).
  final String? name;

  /// Access point MAC address (BSSID).
  final String? bssid;

  /// Local IPv4 address.
  final String? ip;

  /// Local IPv6 address.
  final String? ipv6;

  /// Default gateway IP address.
  final String? gateway;

  /// Subnet mask.
  final String? submask;

  /// Broadcast IP address.
  final String? broadcast;

  /// Explains why saved Wi-Fi passwords cannot be read by third-party apps.
  final String passwordNote;

  @override
  List<Object?> get props => [
    name,
    bssid,
    ip,
    ipv6,
    gateway,
    submask,
    broadcast,
    passwordNote,
  ];
}
