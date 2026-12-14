# routes (auto_route Navigation)

Centralized declarative navigation using `auto_route` and `auto_route_generator`.

## Folder Layout

```text
routes/
├── README.md
├── app_routes.dart                  # AppRouter (@AutoRouterConfig) & route table
└── app_routes.gr.dart               # Generated via `dart run build_runner build`
```

## Regenerate Routes

```bash
dart run build_runner build --delete-conflicting-outputs
```
