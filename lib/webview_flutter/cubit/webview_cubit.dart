import 'package:flutter_bloc/flutter_bloc.dart';

import 'webview_state.dart';

/// Cubit managing URL normalization, load progress, and navigation state.
class WebViewCubit extends Cubit<WebViewState> {
  /// Creates a [WebViewCubit].
  WebViewCubit([WebViewState? initialState])
    : super(initialState ?? const WebViewState());

  /// Normalizes user [input] into a valid HTTP/HTTPS URL or search URL.
  ///
  /// - Inputs with `http://` or `https://` are kept as-is.
  /// - Domain-like inputs without a scheme (e.g. `pub.dev`) get `https://`.
  /// - Free-text queries (e.g. `flutter bloc`) open a Google search URL.
  static String normalizeInput(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return '';

    final lower = trimmed.toLowerCase();
    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      return trimmed;
    }

    final looksLikeDomain = !trimmed.contains(' ') && trimmed.contains('.');
    if (looksLikeDomain) {
      return 'https://$trimmed';
    }

    final encoded = Uri.encodeQueryComponent(trimmed);
    return 'https://www.google.com/search?q=$encoded';
  }

  /// Submits a URL or search query and updates [WebViewState.url].
  ///
  /// Returns the normalized URL, or `null` if [input] was empty.
  String? submitUrl(String input) {
    final normalized = normalizeInput(input);
    if (normalized.isEmpty) return null;

    emit(
      state.copyWith(
        url: normalized,
        isLoading: true,
        progress: 0,
        clearError: true,
      ),
    );
    return normalized;
  }

  /// Updates load progress (`0` to `100`).
  void updateProgress(int progress) {
    emit(
      state.copyWith(
        progress: progress.clamp(0, 100),
        isLoading: progress < 100,
      ),
    );
  }

  /// Records that a page started loading at [url].
  void onPageStarted(String url) {
    emit(
      state.copyWith(
        url: url,
        isLoading: true,
        progress: 0,
        clearError: true,
      ),
    );
  }

  /// Records that a page finished loading and updates navigation flags.
  void onPageFinished({
    required String url,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    emit(
      state.copyWith(
        url: url,
        isLoading: false,
        progress: 100,
        canGoBack: canGoBack,
        canGoForward: canGoForward,
      ),
    );
  }

  /// Records a page load error message.
  void setError(String message) {
    emit(
      state.copyWith(
        isLoading: false,
        errorMessage: message,
      ),
    );
  }
}
