# dio + pretty_dio_logger (REST API Demo)

Demonstrates a `GET` request to `https://fakestoreapi.com/users/5` using `dio`, `pretty_dio_logger`, `Equatable` JSON models, and `UserCubit`.

## Folder Layout

```text
dio/
├── README.md
├── dio.dart                         # Barrel export for lib/dio/
├── client/
│   └── dio_client.dart              # Dio BaseOptions + PrettyDioLogger interceptor
├── models/
│   └── fake_user_model.dart         # FakeUserModel, UserNameModel, UserAddressModel, GeolocationModel
├── service/
│   └── user_api_service.dart        # GET /users/{userId}
└── cubit/
    ├── user_cubit.dart              # Async fetchUser() state management
    └── user_state.dart              # initial, loading, loaded, failure states
```
