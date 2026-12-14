# image_cropper (Pick, Crop & Save Image)

Demonstrates picking an image from the Gallery (`image_picker`), cropping it (`image_cropper`), and saving a copy locally.

## Folder Layout

```text
image_cropper/
├── README.md
├── image_cropper.dart               # Barrel export for lib/image_cropper/
├── cubit/
│   ├── image_crop_cubit.dart        # pickAndCrop(), saveCroppedImage(), clear()
│   └── image_crop_state.dart        # croppedImagePath, savedImagePath, isBusy, statusMessage
└── view/
    └── image_crop_page.dart         # @RoutePage() UI with Pick & Crop, Save & preview
```

## Android Setup

`com.yalantis.ucrop.UCropActivity` is registered in `android/app/src/main/AndroidManifest.xml`.
