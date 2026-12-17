# onesignal_flutter (Push Notifications Setup & Usage Guide)

Step-by-step guide for adding remote push notifications with [`onesignal_flutter`](https://pub.dev/packages/onesignal_flutter) (documentation only — no OneSignal code added to the app).

---

## 1. Install Package

```bash
flutter pub add onesignal_flutter
```

---

## 2. OneSignal Dashboard & Platform Setup

1. Create a free app in the [OneSignal Dashboard](https://dashboard.onesignal.com) and copy your **OneSignal App ID**.
2. **Android (FCM)**:
   - Create/link a Firebase project -> download your Firebase **Service Account JSON** key -> upload it under OneSignal **Settings -> Platforms -> Google Android (FCM)**.
   - Ensure `POST_NOTIFICATIONS` permission is in `android/app/src/main/AndroidManifest.xml` (already added in this repo).
3. **iOS (APNs)**:
   - Open `ios/Runner.xcworkspace` in Xcode -> **Signing & Capabilities** -> add **Push Notifications** and **Background Modes -> Remote notifications**.
   - Upload your Apple **APNs `.p8` Auth Key** under OneSignal **Settings -> Platforms -> Apple iOS (APNs)**.

---

## 3. Initialize OneSignal in `main.dart`

```dart
import 'package:flutter/material.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Optional: verbose logs during development
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

  // Replace with your OneSignal App ID
  OneSignal.initialize('YOUR-ONESIGNAL-APP-ID');

  // Prompt user for notification permission (Android 13+ & iOS)
  await OneSignal.Notifications.requestPermission(true);

  runApp(const MyApp());
}
```

---

## 4. Common Usage Patterns

### Link a Logged-In User (`external_id`) & Tags
```dart
// After user signs in
await OneSignal.login('user_12345');

// Segment users with key-value tags
await OneSignal.User.addTags({
  'plan': 'pro',
  'language': 'en',
});

// On logout
await OneSignal.logout();
```

### Listen for Notification Clicks & Foreground Notifications
```dart
// Handle tap on a notification
OneSignal.Notifications.addClickListener((event) {
  final additionalData = event.notification.additionalData;
  final route = additionalData?['route'];
  // Navigate to target screen based on payload
});

// Control whether foreground notifications display immediately
OneSignal.Notifications.addForegroundWillDisplayListener((event) {
  event.notification.display();
});
```

### Opt In / Opt Out
```dart
await OneSignal.User.pushSubscription.optIn();
await OneSignal.User.pushSubscription.optOut();
```
