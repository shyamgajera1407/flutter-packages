# get_it (Dependency Injection / Service Locator)

Configures `get_it` to wire repositories, services, Cubits, and BLoCs without `BuildContext` boilerplate.

## Folder Layout

```text
get_it/
├── README.md
├── get_it.dart                      # Barrel export for get_it/
├── locator/
│   └── service_locator.dart         # Global `sl` instance, setupServiceLocator(), resetServiceLocator()
└── services/
    └── app_info_service.dart        # Sample singleton service
```

## Registration Types Used

- **`registerSingleton<AppInfoService>`**: Eagerly created once at startup.
- **`registerLazySingleton<TaskRepository>` / `<ThemeCubit>`**: Created on first `sl<T>()` lookup and shared across the app.
- **`registerFactory<TaskBloc>` / `<CounterCubit>`**: Creates a fresh instance on every `sl<T>()` lookup, injecting `sl<TaskRepository>()` automatically.
