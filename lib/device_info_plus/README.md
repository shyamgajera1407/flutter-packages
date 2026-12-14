# device_info_plus (Device Details)

Reads and displays platform device details using `device_info_plus` and `DeviceInfoCubit`.

## Folder Layout

```text
device_info_plus/
├── README.md
├── device_info_plus.dart            # Barrel export for lib/device_info_plus/
├── cubit/
│   ├── device_info_cubit.dart       # Loads BaseDeviceInfo.data via DeviceInfoPlugin
│   └── device_info_state.dart       # initial, loading, loaded, failure states
└── view/
    └── device_info_page.dart        # @RoutePage() list of device properties
```
