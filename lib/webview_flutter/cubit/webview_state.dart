import 'package:equatable/equatable.dart';

/// Immutable state managed by [WebViewCubit].
class WebViewState extends Equatable {
  /// Creates a [WebViewState].
  const WebViewState({
    this.url = 'https://flutter.dev',
    this.progress = 0,
    this.isLoading = false,
    this.canGoBack = false,
    this.canGoForward = false,
    this.errorMessage,
  });

  /// Currently loaded or requested URL.
  final String url;

  /// Page load progress from `0` to `100`.
  final int progress;

  /// Whether the WebView is currently loading a page.
  final bool isLoading;

  /// Whether the WebView can navigate back.
  final bool canGoBack;

  /// Whether the WebView can navigate forward.
  final bool canGoForward;

  /// Optional error message if loading failed.
  final String? errorMessage;

  /// Returns a copy of this state with updated fields.
  WebViewState copyWith({
    String? url,
    int? progress,
    bool? isLoading,
    bool? canGoBack,
    bool? canGoForward,
    String? errorMessage,
    bool clearError = false,
  }) {
    return WebViewState(
      url: url ?? this.url,
      progress: progress ?? this.progress,
      isLoading: isLoading ?? this.isLoading,
      canGoBack: canGoBack ?? this.canGoBack,
      canGoForward: canGoForward ?? this.canGoForward,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    url,
    progress,
    isLoading,
    canGoBack,
    canGoForward,
    errorMessage,
  ];
}
