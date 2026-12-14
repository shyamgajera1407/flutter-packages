# hive_ce (Local Task CRUD)

Lightweight local persistence demo using `hive_ce` and `hive_ce_flutter` for task CRUD storing only `id` and `title`.

## Folder Layout

```text
hive_ce/
├── README.md
├── hive_ce.dart                     # Barrel export for lib/hive_ce/
├── models/
│   └── hive_task.dart               # Equatable model (id + title)
├── repository/
│   └── hive_task_repository.dart    # Hive CE Box<String> CRUD (init, getTasks, addTask, updateTask, deleteTask)
├── cubit/
│   ├── hive_task_cubit.dart         # Cubit coordinating repository CRUD
│   └── hive_task_state.dart         # initial, loading, loaded, failure states
└── view/
    └── hive_task_page.dart          # Add task title + view id/title + edit/delete
```
