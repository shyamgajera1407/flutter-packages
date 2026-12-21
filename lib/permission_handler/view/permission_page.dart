import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../cubit/permission_cubit.dart';
import '../cubit/permission_state.dart';

/// Screen demonstrating Camera & Gallery permissions plus photo capture/preview.
@RoutePage()
class PermissionPage extends StatelessWidget {
  /// Creates a [PermissionPage].
  const PermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Permissions (Camera & Gallery)')),
      body: BlocBuilder<PermissionCubit, PermissionState>(
        builder: (context, state) {
          final cubit = context.read<PermissionCubit>();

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
              _PermissionCard(
                icon: Icons.camera_alt_outlined,
                title: 'Camera Access',
                status: state.cameraStatus,
                buttonLabel: 'Request Camera',
                onPressed: state.isBusy ? null : cubit.requestCamera,
              ),
              const SizedBox(height: 12),
              _PermissionCard(
                icon: Icons.photo_library_outlined,
                title: 'Gallery / Photos Access',
                status: state.galleryStatus,
                buttonLabel: 'Request Gallery',
                onPressed: state.isBusy ? null : cubit.requestGallery,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: state.isBusy ? null : cubit.pickFromCamera,
                      icon: const Icon(Icons.photo_camera),
                      label: const Text('Take Photo'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: state.isBusy ? null : cubit.pickFromGallery,
                      icon: const Icon(Icons.image_outlined),
                      label: const Text('Pick Gallery'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: state.isBusy ? null : cubit.checkAll,
                icon: const Icon(Icons.refresh),
                label: const Text('Check Current Status'),
              ),
              if (state.needsSettings) ...[
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: cubit.openSettings,
                  icon: const Icon(Icons.settings_outlined),
                  label: const Text('Open App Settings'),
                ),
              ],
              const SizedBox(height: 20),
              if (state.selectedImagePath != null)
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListTile(
                        title: const Text('Selected Photo'),
                        subtitle: Text(
                          state.selectedImagePath!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          tooltip: 'Clear photo',
                          icon: const Icon(Icons.close),
                          onPressed: cubit.clearImage,
                        ),
                      ),
                      Image.file(
                        File(state.selectedImagePath!),
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const SizedBox(
                          height: 160,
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
                          Icons.image_search_outlined,
                          size: 40,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'No photo selected yet. Tap Take Photo or Pick Gallery.',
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

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({
    required this.icon,
    required this.title,
    required this.status,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final PermissionStatus status;
  final String buttonLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final granted = status.isGranted || status.isLimited;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: granted
                  ? colorScheme.primaryContainer
                  : colorScheme.surfaceContainerHighest,
              child: Icon(
                icon,
                color: granted
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    PermissionCubit.formatStatus(status),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: granted ? colorScheme.primary : colorScheme.error,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton(
              onPressed: onPressed,
              child: Text(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
