import 'package:equatable/equatable.dart';

/// Immutable state managed by [ImageCropCubit].
class ImageCropState extends Equatable {
  /// Creates an [ImageCropState].
  const ImageCropState({
    this.croppedImagePath,
    this.savedImagePath,
    this.isBusy = false,
    this.statusMessage = 'Pick an image from Gallery to crop and save.',
  });

  /// File path of the cropped image.
  final String? croppedImagePath;

  /// File path where the cropped image was saved.
  final String? savedImagePath;

  /// Whether picking, cropping, or saving is in progress.
  final bool isBusy;

  /// Human-readable status feedback.
  final String statusMessage;

  /// Returns a copy of this state with updated fields.
  ImageCropState copyWith({
    String? croppedImagePath,
    String? savedImagePath,
    bool clearImages = false,
    bool? isBusy,
    String? statusMessage,
  }) {
    return ImageCropState(
      croppedImagePath: clearImages
          ? null
          : (croppedImagePath ?? this.croppedImagePath),
      savedImagePath: clearImages
          ? null
          : (savedImagePath ?? this.savedImagePath),
      isBusy: isBusy ?? this.isBusy,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  List<Object?> get props => [
    croppedImagePath,
    savedImagePath,
    isBusy,
    statusMessage,
  ];
}
