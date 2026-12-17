import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/local_notification_service.dart';
import 'notification_state.dart';

/// Signature for displaying a local notification.
typedef ShowNotificationAction =
    Future<void> Function({
      required int id,
      required String title,
      required String body,
    });

/// Signature for cancelling all local notifications.
typedef CancelAllNotificationsAction = Future<void> Function();

/// Cubit managing local notifications via `flutter_local_notifications`.
class NotificationCubit extends Cubit<NotificationState> {
  /// Creates a [NotificationCubit] with optional overrides for testing.
  NotificationCubit({
    LocalNotificationService? service,
    ShowNotificationAction? showNotification,
    CancelAllNotificationsAction? cancelAll,
  }) : _service = service ?? LocalNotificationService(),
       _showOverride = showNotification,
       _cancelOverride = cancelAll,
       super(const NotificationState());

  final LocalNotificationService _service;
  final ShowNotificationAction? _showOverride;
  final CancelAllNotificationsAction? _cancelOverride;

  /// Sends an immediate local notification with [title] and [body].
  Future<void> sendNotification({
    required String title,
    required String body,
  }) async {
    final trimmedTitle = title.trim();
    final trimmedBody = body.trim();
    if (trimmedTitle.isEmpty) {
      emit(state.copyWith(statusMessage: 'Please enter a notification title.'));
      return;
    }

    emit(state.copyWith(isBusy: true));
    try {
      final nextId = state.sentCount + 1;
      final effectiveBody = trimmedBody.isEmpty
          ? 'Notification #$nextId'
          : trimmedBody;
      final showFn = _showOverride ?? _service.showNotification;
      await showFn(id: nextId, title: trimmedTitle, body: effectiveBody);

      emit(
        state.copyWith(
          isBusy: false,
          sentCount: nextId,
          statusMessage: 'Notification #$nextId shown: "$trimmedTitle"',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Failed to show notification: $error',
        ),
      );
    }
  }

  /// Cancels all active notifications.
  Future<void> cancelAll() async {
    emit(state.copyWith(isBusy: true));
    try {
      final cancelFn = _cancelOverride ?? _service.cancelAll;
      await cancelFn();
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Cleared all notifications.',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isBusy: false,
          statusMessage: 'Cancel failed: $error',
        ),
      );
    }
  }
}
