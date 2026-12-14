import 'package:equatable/equatable.dart';
import 'package:permission_handler/permission_handler.dart';

/// Immutable state managed by [PermissionCubit].
class PermissionState extends Equatable {
  /// Creates a [PermissionState].
  const PermissionState({
    this.cameraStatus = PermissionStatus.denied,
    this.galleryStatus = PermissionStatus.denied,
    this.selectedImagePath,
    this.isBusy = false,
    this.statusMessage = 'Tap Camera or Gallery below to request access.',
  });

  /// Current camera permission status.
  final PermissionStatus cameraStatus;

  /// Current gallery/photos permission status.
  final PermissionStatus galleryStatus;

  /// File path of the photo captured from camera or picked from gallery.
  final String? selectedImagePath;

  /// Whether a permission request or image pick is in progress.
  final bool isBusy;

  /// Human-readable status feedback.
  final String statusMessage;

  /// Whether either permission is permanently denied and requires Settings.
  bool get needsSettings =>
      cameraStatus.isPermanentlyDenied || galleryStatus.isPermanentlyDenied;

  /// Returns a copy of this state with updated fields.
  PermissionState copyWith({
    PermissionStatus? cameraStatus,
    PermissionStatus? galleryStatus,
    String? selectedImagePath,
    bool clearImage = false,
    bool? isBusy,
    String? statusMessage,
  }) {
    return PermissionState(
      cameraStatus: cameraStatus ?? this.cameraStatus,
      galleryStatus: galleryStatus ?? this.galleryStatus,
      selectedImagePath: clearImage
          ? null
          : (selectedImagePath ?? this.selectedImagePath),
      isBusy: isBusy ?? this.isBusy,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  List<Object?> get props => [
    cameraStatus,
    galleryStatus,
    selectedImagePath,
    isBusy,
    statusMessage,
  ];
}
