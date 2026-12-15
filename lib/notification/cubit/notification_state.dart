import 'package:equatable/equatable.dart';

/// Immutable state managed by [NotificationCubit].
class NotificationState extends Equatable {
  /// Creates a [NotificationState].
  const NotificationState({
    this.isBusy = false,
    this.sentCount = 0,
    this.statusMessage = 'Enter a title and body, then tap Send Notification.',
  });

  /// Whether a notification action is in progress.
  final bool isBusy;

  /// Total local notifications sent during this session.
  final int sentCount;

  /// Human-readable status feedback.
  final String statusMessage;

  /// Returns a copy of this state with updated fields.
  NotificationState copyWith({
    bool? isBusy,
    int? sentCount,
    String? statusMessage,
  }) {
    return NotificationState(
      isBusy: isBusy ?? this.isBusy,
      sentCount: sentCount ?? this.sentCount,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  List<Object?> get props => [isBusy, sentCount, statusMessage];
}
