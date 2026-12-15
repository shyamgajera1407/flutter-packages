# connectivity_plus + network_info_plus (Connectivity & Wi-Fi Details)

Checks active connection types via `connectivity_plus` and displays connected Wi-Fi details (SSID, IPv4, IPv6, gateway, subnet mask, BSSID, broadcast IP) via `network_info_plus`.

> Note: Android and iOS restrict third-party apps from reading saved Wi-Fi passwords for OS security reasons. Reading SSID/BSSID on Android 10+ and iOS 13+ requires Location permission (`ACCESS_FINE_LOCATION`).

## Folder Layout

```text
connectivity_plus/
├── README.md
├── connectivity_plus.dart           # Barrel export for lib/connectivity_plus/
├── models/
│   └── wifi_details.dart            # Equatable model for connected Wi-Fi metadata
├── cubit/
│   ├── connectivity_cubit.dart      # checkNow() + NetworkInfo Wi-Fi details loader
│   └── connectivity_state.dart      # results, selectedTarget, wifiDetails, statusMessage
└── view/
    └── connectivity_page.dart       # Tappable icons + Connected Wi-Fi Details card
```
