import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/user_api_service.dart';
import 'user_state.dart';

/// Cubit that loads a [FakeUserModel] from [UserApiService].
class UserCubit extends Cubit<UserState> {
  /// Creates a [UserCubit] wired to [_apiService].
  UserCubit(this._apiService) : super(const UserState());

  final UserApiService _apiService;

  /// Fetches user [userId] (defaults to `5`) via `GET /users/{userId}`.
  Future<void> fetchUser({int userId = 5}) async {
    emit(state.copyWith(status: UserStatus.loading, clearError: true));
    try {
      final user = await _apiService.getUser(userId: userId);
      emit(state.copyWith(status: UserStatus.loaded, user: user));
    } catch (error) {
      emit(
        state.copyWith(
          status: UserStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
