# connectivity_plus (Simple Connectivity Check)

Tap-to-check connectivity demo using `connectivity_plus` and `ConnectivityCubit` with Wi-Fi, Bluetooth, Mobile, Ethernet, and VPN icons.

## Folder Layout

```text
connectivity_plus/
├── README.md
├── connectivity_plus.dart           # Barrel export for lib/connectivity_plus/
├── cubit/
│   ├── connectivity_cubit.dart      # checkNow(target:) via Connectivity().checkConnectivity()
│   └── connectivity_state.dart      # results, selectedTarget, isChecking, statusMessage
└── view/
    └── connectivity_page.dart       # Tappable connectivity icons + Check All button
```
