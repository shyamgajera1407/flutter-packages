# firebase (Auth, Firestore, Google & Apple Sign-In Guide)

This module runs in **local demo mode** by default (`useLiveFirebase = false`) so anyone cloning the repo can test **Create Account**, **Login**, and **Add Data** without a Firebase project. Below is the complete guide to enable **real Firebase** in production.

## Folder Layout

```text
firebase/
├── README.md
├── firebase.dart                              # Barrel export for lib/firebase/
├── auth/
│   └── firebase_auth_demo_service.dart        # Email/Password auth (demo + live toggle)
├── firestore/
│   └── firestore_demo_service.dart            # Firestore add/read (demo + live toggle)
├── cubit/
│   ├── firebase_demo_cubit.dart               # Coordinates Auth & Firestore state
│   └── firebase_demo_state.dart               # userEmail, items, statusMessage, isBusy
└── view/
    └── firebase_demo_page.dart                # @RoutePage() UI for Auth + Firestore demo
```

---

## 1. Firebase Core Setup

1. Install the FlutterFire CLI and configure your project:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This generates `lib/firebase_options.dart` and configures `google-services.json` (Android) and `GoogleService-Info.plist` (iOS/macOS).

2. Initialize Firebase in `lib/main.dart`:
   ```dart
   import 'package:firebase_core/firebase_core.dart';
   import 'firebase_options.dart';

   Future<void> main() async {
     WidgetsFlutterBinding.ensureInitialized();
     await Firebase.initializeApp(
       options: DefaultFirebaseOptions.currentPlatform,
     );
     runApp(const FlutterPackageApp());
   }
   ```

3. Switch the demo services to live mode:
   ```dart
   FirebaseAuthDemoService(useLiveFirebase: true);
   FirestoreDemoService(useLiveFirebase: true);
   ```

---

## 2. Firebase Auth (Email & Password)

```dart
final auth = FirebaseAuth.instance;

// Create Account
await auth.createUserWithEmailAndPassword(
  email: email,
  password: password,
);

// Login
await auth.signInWithEmailAndPassword(
  email: email,
  password: password,
);

// Listen to Auth State
auth.authStateChanges().listen((User? user) {
  // Signed in if user != null
});

// Logout
await auth.signOut();
```

---

## 3. Cloud Firestore (CRUD & Real-Time Streams)

```dart
final db = FirebaseFirestore.instance;

// Add Data
await db.collection('items').add({
  'title': title,
  'note': note,
  'createdAt': FieldValue.serverTimestamp(),
});

// Read Once
final snapshot = await db.collection('items').get();

// Real-Time Stream
Stream<QuerySnapshot<Map<String, dynamic>>> itemsStream() {
  return db
      .collection('items')
      .orderBy('createdAt', descending: true)
      .snapshots();
}

// Update & Delete
await db.collection('items').doc(docId).update({'title': newTitle});
await db.collection('items').doc(docId).delete();
```

---

## 4. Google Sign-In (`google_sign_in`)

1. Add the package and enable **Google** in Firebase Console -> **Authentication -> Sign-in method** (add your Android SHA-1 / SHA-256 fingerprints):
   ```bash
   flutter pub add google_sign_in
   ```

2. Sign in with Google and link to Firebase Auth:
   ```dart
   import 'package:firebase_auth/firebase_auth.dart';
   import 'package:google_sign_in/google_sign_in.dart';

   Future<UserCredential> signInWithGoogle() async {
     final googleSignIn = GoogleSignIn.instance;
     await googleSignIn.initialize();
     final googleUser = await googleSignIn.authenticate();
     final googleAuth = googleUser.authentication;

     final credential = GoogleAuthProvider.credential(
       idToken: googleAuth.idToken,
     );

     return FirebaseAuth.instance.signInWithCredential(credential);
   }
   ```

---

## 5. Apple Sign-In (`sign_in_with_apple`)

1. Add the package, enable **Sign in with Apple** in Xcode (**Signing & Capabilities**), and enable **Apple** in Firebase Console -> **Authentication -> Sign-in method**:
   ```bash
   flutter pub add sign_in_with_apple crypto
   ```

2. Sign in with Apple using a secure nonce:
   ```dart
   import 'dart:convert';
   import 'dart:math';
   import 'package:crypto/crypto.dart';
   import 'package:firebase_auth/firebase_auth.dart';
   import 'package:sign_in_with_apple/sign_in_with_apple.dart';

   String _generateNonce([int length = 32]) {
     const charset =
         '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
     final random = Random.secure();
     return List.generate(
       length,
       (_) => charset[random.nextInt(charset.length)],
     ).join();
   }

   Future<UserCredential> signInWithApple() async {
     final rawNonce = _generateNonce();
     final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

     final appleCredential = await SignInWithApple.getAppleIDCredential(
       scopes: [
         AppleIDAuthorizationScopes.email,
         AppleIDAuthorizationScopes.fullName,
       ],
       nonce: hashedNonce,
     );

     final oauthCredential = OAuthProvider('apple.com').credential(
       idToken: appleCredential.identityToken,
       rawNonce: rawNonce,
     );

     return FirebaseAuth.instance.signInWithCredential(oauthCredential);
   }
   ```

---

## 6. Firebase Remote Config (`firebase_remote_config`)

1. Add the package and create parameters in Firebase Console -> **Engage -> Remote Config**:
   ```bash
   flutter pub add firebase_remote_config
   ```

2. Configure defaults, fetch, activate, and listen for live updates:
   ```dart
   import 'package:firebase_remote_config/firebase_remote_config.dart';

   Future<FirebaseRemoteConfig> initRemoteConfig() async {
     final remoteConfig = FirebaseRemoteConfig.instance;

     await remoteConfig.setConfigSettings(
       RemoteConfigSettings(
         fetchTimeout: const Duration(seconds: 15),
         minimumFetchInterval: const Duration(hours: 1),
       ),
     );

     // Fallback values used before the first fetch succeeds
     await remoteConfig.setDefaults(const {
       'welcome_message': 'Welcome to Flutter!',
       'enable_new_feature': false,
       'max_items': 20,
     });

     await remoteConfig.fetchAndActivate();

     // Optional: listen to real-time config updates
     remoteConfig.onConfigUpdated.listen((event) async {
       await remoteConfig.activate();
     });

     return remoteConfig;
   }

   // Read values anywhere after initRemoteConfig()
   final rc = FirebaseRemoteConfig.instance;
   final welcomeText = rc.getString('welcome_message');
   final isFeatureEnabled = rc.getBool('enable_new_feature');
   final maxItems = rc.getInt('max_items');
   ```
