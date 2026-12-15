import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import 'url_launcher_state.dart';

/// Callback signature for launching a [Uri].
typedef UriLaunchAction = Future<bool> Function(Uri uri, LaunchMode mode);

/// Cubit launching external apps (Email, Phone, SMS, Browser, Maps) via `url_launcher`.
class UrlLauncherCubit extends Cubit<UrlLauncherState> {
  /// Creates a [UrlLauncherCubit] with an optional [launcher] for testing.
  UrlLauncherCubit({UriLaunchAction? launcher})
    : _launcher = launcher ?? _defaultLaunch,
      super(const UrlLauncherState());

  final UriLaunchAction _launcher;

  static Future<bool> _defaultLaunch(Uri uri, LaunchMode mode) {
    return launchUrl(uri, mode: mode);
  }

  /// Launches [uri] using [mode] and updates [UrlLauncherState.statusMessage].
  Future<void> openUri(
    Uri uri, {
    LaunchMode mode = LaunchMode.externalApplication,
    String? label,
  }) async {
    emit(state.copyWith(isLaunching: true, lastUri: uri.toString()));
    try {
      final launched = await _launcher(uri, mode);
      emit(
        state.copyWith(
          isLaunching: false,
          statusMessage: launched
              ? 'Opened ${label ?? uri.toString()}'
              : 'Could not open ${label ?? uri.toString()}',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLaunching: false,
          statusMessage: 'Launch failed: $error',
        ),
      );
    }
  }

  /// Normalizes custom [input] into a [Uri] and opens it in an external app.
  Future<void> openCustomInput(String input) async {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return;

    final normalized =
        trimmed.contains('://') ||
            trimmed.startsWith('mailto:') ||
            trimmed.startsWith('tel:') ||
            trimmed.startsWith('sms:')
        ? trimmed
        : 'https://$trimmed';

    final uri = Uri.tryParse(normalized);
    if (uri == null) {
      emit(state.copyWith(statusMessage: 'Invalid URL: $trimmed'));
      return;
    }

    await openUri(uri, label: normalized);
  }
}
