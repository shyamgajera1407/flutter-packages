# Cubit Example (MVVM)

Lightweight method-driven state management examples using `Cubit<State>` from `flutter_bloc`.

## Folder Layout

```text
cubit/
├── cubit.dart                       # Barrel export for Cubit modules
├── counter_cubit/
│   ├── counter_cubit.dart           # Direct methods: increment, decrement, setStep, reset
│   └── counter_state.dart           # Immutable Equatable state with history
├── theme_cubit/
│   └── theme_cubit.dart             # Manages ThemeMode across the app
└── view/
    └── counter_cubit_view.dart      # UI consuming CounterCubit with BlocBuilder
```

## Flow

`View (CounterCubitView)` -> calls method (`cubit.increment()`) -> `CounterCubit` -> emits `CounterState` -> UI rebuilds.
