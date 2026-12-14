import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'permission_state.dart';

/// Callback signature for checking or requesting a [Permission].
typedef PermissionAction = Future<PermissionStatus> Function(Permission);

/// Callback signature for opening OS app settings.
typedef OpenSettingsAction = Future<bool> Function();

/// Callback signature for picking an image from [ImageSource].
typedef ImagePickerAction = Future<String?> Function(ImageSource source);

/// Cubit managing Camera & Gallery permissions and photo picking.
class PermissionCubit extends Cubit<PermissionState> {
  /// Creates a [PermissionCubit] with optional overrides for testing.
  PermissionCubit({
    PermissionAction? checkPermission,
    PermissionAction? requestPermission,
    OpenSettingsAction? openSettings,
    ImagePickerAction? pickImage,
  }) : _checkPermission = checkPermission ?? ((p) => p.status),
       _requestPermission = requestPermission ?? ((p) => p.request()),
       _openSettings = openSettings ?? openAppSettings,
       _pickImage = pickImage ?? _defaultPickImage,
       super(const PermissionState());

  final PermissionAction _checkPermission;
  final PermissionAction _requestPermission;
  final OpenSettingsAction _openSettings;
  final ImagePickerAction _pickImage;

  static Future<String?> _defaultPickImage(ImageSource source) async {
    final file = await ImagePicker().pickImage(source: source);
    return file?.path;
  }

  /// Formats a [PermissionStatus] into a readable label.
  static String formatStatus(PermissionStatus status) {
    if (status.isGranted) return 'Granted';
    if (status.isLimited) return 'Limited Access';
    if (status.isPermanentlyDenied) return 'Permanently Denied';
    if (status.isRestricted) return 'Restricted';
    if (status.isProvisional) return 'Provisional';
    return 'Denied';
  }

  /// Checks current status for both Camera and Gallery permissions.
  Future<void> checkAll() async {
    emit(state.copyWith(isBusy: true));
    try {
      final camera = await _checkPermission(Permission.camera);
      final gallery = await _checkPermission(Permission.photos);
      emit(
        state.copyWith(
          cameraStatus: camera,
          galleryStatus: gallery,
          isBusy: false,
          statusMessage:
              'Camera: ${formatStatus(camera)} | Gallery: ${formatStatus(gallery)}',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Status check failed: $error',
        ),
      );
    }
  }

  /// Requests Camera permission (`Permission.camera`).
  Future<void> requestCamera() async {
    emit(state.copyWith(isBusy: true));
    try {
      final status = await _requestPermission(Permission.camera);
      emit(
        state.copyWith(
          cameraStatus: status,
          isBusy: false,
          statusMessage: 'Camera permission: ${formatStatus(status)}',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Camera request failed: $error',
        ),
      );
    }
  }

  /// Requests Gallery / Photos permission (`Permission.photos`).
  Future<void> requestGallery() async {
    emit(state.copyWith(isBusy: true));
    try {
      final status = await _requestPermission(Permission.photos);
      emit(
        state.copyWith(
          galleryStatus: status,
          isBusy: false,
          statusMessage: 'Gallery permission: ${formatStatus(status)}',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Gallery request failed: $error',
        ),
      );
    }
  }

  /// Ensures Camera permission is granted, then captures a photo.
  Future<void> pickFromCamera() async {
    emit(state.copyWith(isBusy: true));
    try {
      final status = await _requestPermission(Permission.camera);
      if (!status.isGranted) {
        emit(
          state.copyWith(
            cameraStatus: status,
            isBusy: false,
            statusMessage: 'Camera permission: ${formatStatus(status)}',
          ),
        );
        return;
      }

      final path = await _pickImage(ImageSource.camera);
      emit(
        state.copyWith(
          cameraStatus: status,
          selectedImagePath: path,
          isBusy: false,
          statusMessage: path != null
              ? 'Photo captured from Camera'
              : 'Camera capture cancelled',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Camera capture failed: $error',
        ),
      );
    }
  }

  /// Ensures Gallery permission is granted, then picks an image.
  Future<void> pickFromGallery() async {
    emit(state.copyWith(isBusy: true));
    try {
      final status = await _requestPermission(Permission.photos);
      if (!status.isGranted && !status.isLimited) {
        emit(
          state.copyWith(
            galleryStatus: status,
            isBusy: false,
            statusMessage: 'Gallery permission: ${formatStatus(status)}',
          ),
        );
        return;
      }

      final path = await _pickImage(ImageSource.gallery);
      emit(
        state.copyWith(
          galleryStatus: status,
          selectedImagePath: path,
          isBusy: false,
          statusMessage: path != null
              ? 'Image selected from Gallery'
              : 'Gallery selection cancelled',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Gallery pick failed: $error',
        ),
      );
    }
  }

  /// Clears the previewed image.
  void clearImage() {
    emit(
      state.copyWith(
        clearImage: true,
        statusMessage: 'Cleared selected image',
      ),
    );
  }

  /// Opens the system app settings page.
  Future<void> openSettings() async {
    await _openSettings();
  }
}
