# flutter_package

An open-source Flutter **MVVM + `flutter_bloc` + `get_it` + `webview_flutter`** demo repository designed as a clean reference structure for developers.

## Folder Structure

```text
slang.yaml                            # Slang i18n configuration
assets/animations/demo_animation.json # Local Lottie animation asset
melos_apps/
├── README.md                         # Overview of Melos-managed apps
├── admin_app/
│   ├── pubspec.yaml
│   └── lib/
│       ├── main.dart
│       └── homescreen.dart           # Welcome Admin screen
└── user_app/
    ├── pubspec.yaml
    └── lib/
        ├── main.dart
        └── homescreen.dart           # Welcome User screen
lib/
├── main.dart                         # App entry point, BlocObserver & get_it setup
├── app.dart                          # Root MaterialApp & MultiBlocProvider wired via get_it
├── home_screen.dart                  # Launcher screen with buttons to open each package demo
├── flutter_package.dart              # Single barrel file exporting all packages
├── connectivity_plus/
│   ├── README.md                     # Overview of connectivity_plus icon checker
│   ├── connectivity_plus.dart        # Module barrel export
│   ├── cubit/                        # ConnectivityCubit & ConnectivityState
│   └── view/connectivity_page.dart   # Tappable Wi-Fi, Bluetooth, Mobile, Ethernet & VPN icons
├── device_info_plus/
│   ├── README.md                     # Overview of device_info_plus device details
│   ├── device_info_plus.dart         # Module barrel export
│   ├── cubit/                        # DeviceInfoCubit & DeviceInfoState
│   └── view/device_info_page.dart    # Device details list UI
├── dio/
│   ├── README.md                     # Overview of dio + pretty_dio_logger API module
│   ├── dio.dart                      # Module barrel export
│   ├── client/dio_client.dart        # Dio BaseOptions + PrettyDioLogger
│   ├── models/fake_user_model.dart   # Equatable models for FakeStoreAPI user
│   ├── service/user_api_service.dart # GET /users/5 endpoint
│   └── cubit/                        # UserCubit & UserState
├── envied/
│   └── README.md                     # How to use envied for .env secrets (docs only)
├── firebase/
│   ├── README.md                     # Overview of firebase_auth & cloud_firestore demo
│   ├── firebase.dart                 # Module barrel export
│   ├── auth/firebase_auth_demo_service.dart
│   ├── firestore/firestore_demo_service.dart
│   ├── cubit/                        # FirebaseDemoCubit & FirebaseDemoState
│   └── view/firebase_demo_page.dart  # Create Account, Login & Add Data UI
├── flutter_bloc/
│   ├── README.md                     # Overview of the flutter_bloc demo module
│   ├── flutter_bloc.dart             # Module barrel export
│   ├── app_bloc_observer.dart        # Global BlocObserver logging transitions & errors
│   ├── bloc/                         # Event-driven MVVM BLoC example
│   │   ├── README.md
│   │   ├── bloc.dart
│   │   ├── models/task_item.dart
│   │   ├── repository/task_repository.dart
│   │   ├── task_bloc/
│   │   │   ├── task_bloc.dart
│   │   │   ├── task_event.dart
│   │   │   └── task_state.dart
│   │   └── view/task_bloc_view.dart
│   └── cubit/                        # Method-driven MVVM Cubit example
│       ├── README.md
│       ├── cubit.dart
│       ├── counter_cubit/
│       │   ├── counter_cubit.dart
│       │   └── counter_state.dart
│       ├── theme_cubit/theme_cubit.dart
│       └── view/counter_cubit_view.dart
├── flutter_spinkit/
│   ├── README.md                     # Overview of 5 flutter_spinkit loaders
│   ├── flutter_spinkit.dart          # Module barrel export
│   └── view/spinkit_page.dart        # Wave, FadingCircle, Pulse, ThreeBounce, DoubleBounce
├── get_it/
│   ├── README.md                     # Overview of get_it service locator setup
│   ├── get_it.dart                   # Module barrel export
│   ├── locator/
│   │   └── service_locator.dart      # Global `sl` registrations for repos, Cubits & BLoCs
│   └── services/
│       └── app_info_service.dart     # Sample singleton service
└── hive_ce/
    ├── README.md                     # Overview of hive_ce task CRUD module
    ├── hive_ce.dart                  # Module barrel export
    ├── models/hive_task.dart         # Equatable model (id + title)
    ├── repository/hive_task_repository.dart
    ├── cubit/                        # HiveTaskCubit & HiveTaskState
    └── view/hive_task_page.dart      # Task title add, view (id + title), edit & delete
└── image_cropper/
    ├── README.md                     # Overview of image_cropper pick, crop & save
    ├── image_cropper.dart            # Module barrel export
    ├── cubit/                        # ImageCropCubit & ImageCropState
    └── view/image_crop_page.dart     # Pick & Crop, Save & preview UI
├── in_app_purchase/
│   ├── README.md                     # Overview & Flutter usage guide (docs only)
│   ├── ANDROID.md                    # Google Play Billing setup & testing
│   └── IOS.md                        # Apple StoreKit setup & testing
└── lottie/
    ├── README.md                     # Overview of lottie local JSON animation
    ├── lottie.dart                   # Module barrel export
    └── view/lottie_page.dart         # AnimationController + playback controls
└── permission_handler/
    ├── README.md                     # Overview of Camera & Gallery permissions
    ├── permission_handler.dart       # Module barrel export
    ├── cubit/                        # PermissionCubit & PermissionState
    └── view/permission_page.dart     # Camera & Gallery permission request UI
└── routes/
    ├── README.md                     # Overview of auto_route navigation
    ├── app_routes.dart               # AppRouter (@AutoRouterConfig) & route table
    └── app_routes.gr.dart            # Generated routes
└── slang/
    ├── README.md                     # Overview of slang EN/GU/HI localization
    ├── slang.dart                    # Module barrel export
    ├── i18n/                         # en.i18n.json, gu.i18n.json, hi.i18n.json
    ├── generated/strings.g.dart      # Generated type-safe translations
    └── view/slang_page.dart          # Translated texts + 3 language buttons
└── top_snackbar_flutter/
    ├── README.md                     # Overview of top_snackbar_flutter demo
    ├── top_snackbar_flutter.dart     # Module barrel export
    └── view/top_snackbar_page.dart   # Success, Info & Error top snackbar triggers
└── url_launcher/
    ├── README.md                     # Overview of url_launcher external links
    ├── url_launcher.dart             # Module barrel export
    ├── cubit/                        # UrlLauncherCubit & UrlLauncherState
    └── view/url_launcher_page.dart   # Email (demo@gmail.com), Phone, SMS & Maps
└── webview_flutter/
    ├── README.md                     # Overview of WebView search & browser module
    ├── webview_flutter.dart          # Module barrel export
    ├── cubit/
    │   ├── webview_cubit.dart        # URL normalization, progress & navigation state
    │   └── webview_state.dart        # Immutable Equatable WebView state
    └── view/
        └── webview_page.dart         # Search/URL bar + WebViewWidget + navigation controls
```

## Module Guides

- [melos_apps/README.md](melos_apps/README.md) — `melos` multi-app workspace (`admin_app` & `user_app`)
- [connectivity_plus/README.md](lib/connectivity_plus/README.md) — `connectivity_plus` icon connectivity check
- [device_info_plus/README.md](lib/device_info_plus/README.md) — `device_info_plus` device details
- [dio/README.md](lib/dio/README.md) — `dio` + `pretty_dio_logger` API module
- [envied/README.md](lib/envied/README.md) — `envied` `.env` secrets & obfuscation guide (docs only)
- [firebase/README.md](lib/firebase/README.md) — `firebase_auth` & `cloud_firestore` demo
- [flutter_bloc/README.md](lib/flutter_bloc/README.md) — `flutter_bloc` module overview
- [flutter_bloc/bloc/README.md](lib/flutter_bloc/bloc/README.md) — `TaskBloc` MVVM flow
- [flutter_bloc/cubit/README.md](lib/flutter_bloc/cubit/README.md) — `CounterCubit` & `ThemeCubit` MVVM flow
- [flutter_spinkit/README.md](lib/flutter_spinkit/README.md) — `flutter_spinkit` 5 loading animations
- [get_it/README.md](lib/get_it/README.md) — `get_it` dependency injection setup
- [hive_ce/README.md](lib/hive_ce/README.md) — `hive_ce` local task CRUD (`id` + `title`)
- [image_cropper/README.md](lib/image_cropper/README.md) — `image_cropper` pick, crop & save image
- [in_app_purchase/README.md](lib/in_app_purchase/README.md) — `in_app_purchase` Android ([ANDROID.md](lib/in_app_purchase/ANDROID.md)) & iOS ([IOS.md](lib/in_app_purchase/IOS.md)) guides (docs only)
- [lottie/README.md](lib/lottie/README.md) — `lottie` local JSON animation demo
- [permission_handler/README.md](lib/permission_handler/README.md) — `permission_handler` Camera & Gallery permissions
- [routes/README.md](lib/routes/README.md) — `auto_route` centralized navigation
- [slang/README.md](lib/slang/README.md) — `slang` English, Gujarati & Hindi translations
- [top_snackbar_flutter/README.md](lib/top_snackbar_flutter/README.md) — `top_snackbar_flutter` top snackbar demo
- [url_launcher/README.md](lib/url_launcher/README.md) — `url_launcher` email, phone, SMS & external apps
- [webview_flutter/README.md](lib/webview_flutter/README.md) — `webview_flutter` search & browser module

## Run & Test

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
