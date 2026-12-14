import '../client/dio_client.dart';
import '../models/fake_user_model.dart';

/// API service fetching user data from FakeStoreAPI via [DioClient].
class UserApiService {
  /// Creates a [UserApiService] backed by [_client].
  const UserApiService(this._client);

  final DioClient _client;

  /// Sends a `GET /users/{userId}` request and parses [FakeUserModel].
  ///
  /// Defaults to user `5` (`https://fakestoreapi.com/users/5`).
  Future<FakeUserModel> getUser({int userId = 5}) async {
    final response = await _client.dio.get<Map<String, dynamic>>(
      '/users/$userId',
    );
    final data = response.data;
    if (data == null) {
      throw FormatException('Empty response body for /users/$userId');
    }
    return FakeUserModel.fromJson(data);
  }
}
