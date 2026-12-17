# notification (Local Notifications & OneSignal Push Guide)

Includes a working **local notifications** demo using `flutter_local_notifications` and a complete setup guide for **push notifications** with `onesignal_flutter`.

## Folder Layout

```text
notification/
├── README.md
├── ONESIGNAL.md                             # onesignal_flutter setup & usage guide (docs only)
├── notification.dart                        # Barrel export for lib/notification/
├── service/
│   └── local_notification_service.dart      # FlutterLocalNotificationsPlugin wrapper
├── cubit/
│   ├── notification_cubit.dart              # sendNotification(), cancelAll()
│   └── notification_state.dart              # isBusy, sentCount, statusMessage
└── view/
    └── notification_page.dart               # @RoutePage() UI for sending local notifications
```

## Guides

- [ONESIGNAL.md](ONESIGNAL.md) — `onesignal_flutter` push notifications setup, permissions, login/tags & click listeners
