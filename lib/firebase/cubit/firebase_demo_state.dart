import 'package:equatable/equatable.dart';

import '../firestore/firestore_demo_service.dart';

/// Immutable state for [FirebaseDemoCubit].
class FirebaseDemoState extends Equatable {
  /// Creates a [FirebaseDemoState].
  const FirebaseDemoState({
    this.userEmail,
    this.items = const [],
    this.statusMessage,
    this.isBusy = false,
  });

  /// Signed-in demo user email, or `null` if signed out.
  final String? userEmail;

  /// Demo Firestore documents added in the UI.
  final List<FirestoreDemoItem> items;

  /// Feedback message shown after auth or Firestore actions.
  final String? statusMessage;

  /// Whether an action is currently running.
  final bool isBusy;

  /// Whether a demo user is currently signed in.
  bool get isLoggedIn => userEmail != null;

  /// Returns a copy of this state with updated fields.
  FirebaseDemoState copyWith({
    String? userEmail,
    bool clearUser = false,
    List<FirestoreDemoItem>? items,
    String? statusMessage,
    bool? isBusy,
  }) {
    return FirebaseDemoState(
      userEmail: clearUser ? null : (userEmail ?? this.userEmail),
      items: items ?? this.items,
      statusMessage: statusMessage ?? this.statusMessage,
      isBusy: isBusy ?? this.isBusy,
    );
  }

  @override
  List<Object?> get props => [userEmail, items, statusMessage, isBusy];
}
