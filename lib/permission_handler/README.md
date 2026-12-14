# permission_handler (Camera & Gallery Permissions)

Handles runtime permissions for **Camera** (`Permission.camera`) and **Gallery / Photos** (`Permission.photos`), including `granted`, `denied`, `permanentlyDenied`, and **Open App Settings**.

## Folder Layout

```text
permission_handler/
├── README.md
├── permission_handler.dart          # Barrel export for lib/permission_handler/
├── cubit/
│   ├── permission_cubit.dart        # checkAll, requestCamera, requestGallery, openSettings
│   └── permission_state.dart        # cameraStatus, galleryStatus, isBusy, statusMessage
└── view/
    └── permission_page.dart         # @RoutePage() UI for Camera & Gallery permissions
```

## Platform Configuration

- **Android** (`android/app/src/main/AndroidManifest.xml`):
  - `android.permission.CAMERA`
  - `android.permission.READ_MEDIA_IMAGES` (Android 13+)
  - `android.permission.READ_EXTERNAL_STORAGE` (`maxSdkVersion="32"` for Android <= 12)
- **iOS** (`ios/Runner/Info.plist`):
  - `NSCameraUsageDescription`
  - `NSPhotoLibraryUsageDescription`
