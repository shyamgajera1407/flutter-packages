import 'package:equatable/equatable.dart';

/// Immutable state managed by [UrlLauncherCubit].
class UrlLauncherState extends Equatable {
  /// Creates a [UrlLauncherState].
  const UrlLauncherState({
    this.isLaunching = false,
    this.lastUri,
    this.statusMessage = 'Tap an action below to open an external app or link.',
  });

  /// Whether a launch request is in progress.
  final bool isLaunching;

  /// Last URI attempted.
  final String? lastUri;

  /// Human-readable status feedback.
  final String statusMessage;

  /// Returns a copy of this state with updated fields.
  UrlLauncherState copyWith({
    bool? isLaunching,
    String? lastUri,
    String? statusMessage,
  }) {
    return UrlLauncherState(
      isLaunching: isLaunching ?? this.isLaunching,
      lastUri: lastUri ?? this.lastUri,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  List<Object?> get props => [isLaunching, lastUri, statusMessage];
}
