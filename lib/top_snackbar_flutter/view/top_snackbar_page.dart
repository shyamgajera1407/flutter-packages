import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

/// Showcases Success, Info, and Error top snackbars via `top_snackbar_flutter`.
@RoutePage()
class TopSnackBarPage extends StatelessWidget {
  /// Creates a [TopSnackBarPage].
  const TopSnackBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top SnackBar Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: () {
                showTopSnackBar(
                  Overlay.of(context),
                  const CustomSnackBar.success(
                    message: 'Success! Operation completed.',
                  ),
                );
              },
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Show Success Top SnackBar'),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () {
                showTopSnackBar(
                  Overlay.of(context),
                  const CustomSnackBar.info(
                    message: 'Info: Here is a helpful update.',
                  ),
                );
              },
              icon: const Icon(Icons.info_outline),
              label: const Text('Show Info Top SnackBar'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                showTopSnackBar(
                  Overlay.of(context),
                  const CustomSnackBar.error(
                    message: 'Error! Something went wrong.',
                  ),
                );
              },
              icon: const Icon(Icons.error_outline),
              label: const Text('Show Error Top SnackBar'),
            ),
          ],
        ),
      ),
    );
  }
}
