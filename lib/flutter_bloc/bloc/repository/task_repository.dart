import '../models/task_item.dart';

/// Contract for loading and mutating tasks in the MVVM data layer.
abstract interface class TaskRepository {
  /// Fetches all persisted tasks.
  Future<List<TaskItem>> fetchTasks();

  /// Adds a new task with [title] and returns the created [TaskItem].
  Future<TaskItem> addTask(String title);

  /// Toggles completion state for the task matching [id].
  Future<TaskItem> toggleTask(String id);

  /// Deletes the task matching [id].
  Future<void> deleteTask(String id);
}

/// In-memory [TaskRepository] implementation with seeded sample tasks.
class InMemoryTaskRepository implements TaskRepository {
  /// Creates an [InMemoryTaskRepository] optionally seeded with [initialTasks].
  InMemoryTaskRepository({List<TaskItem>? initialTasks})
    : _tasks = List<TaskItem>.from(
        initialTasks ??
            const [
              TaskItem(
                id: '1',
                title: 'Explore TaskBloc (Events -> States)',
                isCompleted: true,
              ),
              TaskItem(
                id: '2',
                title: 'Try CounterCubit (Direct methods -> States)',
              ),
              TaskItem(
                id: '3',
                title: 'Inspect AppBlocObserver logs in console',
              ),
            ],
      );

  final List<TaskItem> _tasks;
  int _nextId = 4;

  @override
  Future<List<TaskItem>> fetchTasks() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List<TaskItem>.unmodifiable(_tasks);
  }

  @override
  Future<TaskItem> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Task title cannot be empty.');
    }
    final item = TaskItem(
      id: '${_nextId++}',
      title: trimmed,
    );
    _tasks.insert(0, item);
    return item;
  }

  @override
  Future<TaskItem> toggleTask(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) {
      throw StateError('Task with id "$id" not found.');
    }
    final updated = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    _tasks[index] = updated;
    return updated;
  }

  @override
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
  }
}
