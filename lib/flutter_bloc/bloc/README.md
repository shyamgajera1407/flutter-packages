# BLoC Example (MVVM)

Event-driven state management example using `Bloc<TaskEvent, TaskState>` from `flutter_bloc`.

## Folder Layout

```text
bloc/
├── bloc.dart                        # Barrel export for this BLoC feature
├── models/
│   └── task_item.dart               # Immutable Equatable Model + TaskFilter
├── repository/
│   └── task_repository.dart         # Data contract & InMemoryTaskRepository
├── task_bloc/
│   ├── task_bloc.dart               # Maps TaskEvent -> TaskState via TaskRepository
│   ├── task_event.dart              # Sealed Equatable events
│   └── task_state.dart              # Immutable UI state (loading, loaded, failure)
└── view/
    └── task_bloc_view.dart          # UI consuming TaskBloc with BlocConsumer
```

## Flow

`View (TaskBlocView)` -> dispatches `TaskEvent` -> `TaskBloc` -> calls `TaskRepository` -> emits `TaskState` -> UI rebuilds.
