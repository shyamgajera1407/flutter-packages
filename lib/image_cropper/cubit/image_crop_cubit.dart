import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'image_crop_state.dart';

/// Signature for picking a gallery image path.
typedef GalleryPickAction = Future<String?> Function();

/// Signature for cropping a source image path.
typedef CropImageAction = Future<String?> Function(String sourcePath);

/// Signature for saving a cropped image path and returning the saved path.
typedef SaveImageAction = Future<String> Function(String croppedPath);

/// Cubit handling gallery picking, cropping (`image_cropper`), and saving.
class ImageCropCubit extends Cubit<ImageCropState> {
  /// Creates an [ImageCropCubit] with optional overrides for testing.
  ImageCropCubit({
    GalleryPickAction? pickGalleryImage,
    CropImageAction? cropImage,
    SaveImageAction? saveImage,
  }) : _pickGalleryImage = pickGalleryImage ?? _defaultPickGallery,
       _cropImage = cropImage ?? _defaultCropImage,
       _saveImage = saveImage ?? _defaultSaveImage,
       super(const ImageCropState());

  final GalleryPickAction _pickGalleryImage;
  final CropImageAction _cropImage;
  final SaveImageAction _saveImage;

  static Future<String?> _defaultPickGallery() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    return file?.path;
  }

  static Future<String?> _defaultCropImage(String sourcePath) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: sourcePath,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: const Color(0xFF2563EB),
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: 'Crop Image'),
      ],
    );
    return cropped?.path;
  }

  static Future<String> _defaultSaveImage(String croppedPath) async {
    final source = File(croppedPath);
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final targetPath =
        '${Directory.systemTemp.path}${Platform.pathSeparator}cropped_$timestamp.jpg';
    final savedFile = await source.copy(targetPath);
    return savedFile.path;
  }

  /// Picks an image from the gallery and opens the cropper.
  Future<void> pickAndCrop() async {
    emit(state.copyWith(isBusy: true));
    try {
      final pickedPath = await _pickGalleryImage();
      if (pickedPath == null) {
        emit(
          state.copyWith(
            isBusy: false,
            statusMessage: 'Gallery selection cancelled.',
          ),
        );
        return;
      }

      final croppedPath = await _cropImage(pickedPath);
      if (croppedPath == null) {
        emit(
          state.copyWith(
            isBusy: false,
            statusMessage: 'Image cropping cancelled.',
          ),
        );
        return;
      }

      emit(
        ImageCropState(
          croppedImagePath: croppedPath,
          isBusy: false,
          statusMessage: 'Image cropped! Tap Save to store a copy.',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Crop failed: $error',
        ),
      );
    }
  }

  /// Saves the currently cropped image to local storage.
  Future<void> saveCroppedImage() async {
    final croppedPath = state.croppedImagePath;
    if (croppedPath == null) return;

    emit(state.copyWith(isBusy: true));
    try {
      final savedPath = await _saveImage(croppedPath);
      emit(
        state.copyWith(
          savedImagePath: savedPath,
          isBusy: false,
          statusMessage: 'Saved to: $savedPath',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Save failed: $error',
        ),
      );
    }
  }

  /// Clears the cropped and saved image state.
  void clear() {
    emit(const ImageCropState());
  }
}
