import 'package:equatable/equatable.dart';

import '../models/fake_user_model.dart';

/// Lifecycle status for [UserCubit].
enum UserStatus {
  /// Initial idle state before any API call.
  initial,

  /// GET request in flight.
  loading,

  /// [FakeUserModel] successfully fetched and parsed.
  loaded,

  /// Request failed; see [UserState.errorMessage].
  failure,
}

/// Immutable state exposed by [UserCubit].
class UserState extends Equatable {
  /// Creates a [UserState].
  const UserState({
    this.status = UserStatus.initial,
    this.user,
    this.errorMessage,
  });

  /// Current async status.
  final UserStatus status;

  /// Parsed user from `https://fakestoreapi.com/users/{id}`.
  final FakeUserModel? user;

  /// Error message if the request failed.
  final String? errorMessage;

  /// Returns a copy of this state with updated fields.
  UserState copyWith({
    UserStatus? status,
    FakeUserModel? user,
    String? errorMessage,
    bool clearError = false,
  }) {
    return UserState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage];
}
