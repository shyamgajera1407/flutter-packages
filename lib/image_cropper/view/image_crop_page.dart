import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/image_crop_cubit.dart';
import '../cubit/image_crop_state.dart';

/// Screen for picking an image from Gallery, cropping it, and saving it.
@RoutePage()
class ImageCropPage extends StatelessWidget {
  /// Creates an [ImageCropPage].
  const ImageCropPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Cropper Demo')),
      body: BlocBuilder<ImageCropCubit, ImageCropState>(
        builder: (context, state) {
          final cubit = context.read<ImageCropCubit>();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    state.statusMessage,
                    style: Theme.of(context).textTheme.titleSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: state.isBusy ? null : cubit.pickAndCrop,
                      icon: const Icon(Icons.crop),
                      label: const Text('Pick & Crop'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed:
                          state.isBusy || state.croppedImagePath == null
                              ? null
                              : cubit.saveCroppedImage,
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (state.croppedImagePath != null)
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListTile(
                        title: const Text('Cropped Image'),
                        subtitle: Text(
                          state.savedImagePath ?? state.croppedImagePath!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          tooltip: 'Clear image',
                          icon: const Icon(Icons.close),
                          onPressed: cubit.clear,
                        ),
                      ),
                      Image.file(
                        File(state.croppedImagePath!),
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const SizedBox(
                          height: 180,
                          child: Center(
                            child: Icon(Icons.broken_image_outlined, size: 48),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.crop_original_outlined,
                          size: 40,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'No cropped image yet. Tap Pick & Crop to choose from Gallery.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
