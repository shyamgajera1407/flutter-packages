import 'package:equatable/equatable.dart';

import '../models/task_item.dart';

/// Lifecycle status of the task list managed by [TaskBloc].
enum TaskStatus {
  /// Before the first load begins.
  initial,

  /// Asynchronous load in progress.
  loading,

  /// Tasks loaded and ready for display.
  loaded,

  /// An operation failed; see [TaskState.errorMessage].
  failure,
}

/// Immutable MVVM ViewModel state exposed by [TaskBloc].
class TaskState extends Equatable {
  /// Creates a [TaskState].
  const TaskState({
    this.status = TaskStatus.initial,
    this.tasks = const [],
    this.filter = TaskFilter.all,
    this.errorMessage,
  });

  /// Current async status.
  final TaskStatus status;

  /// Full list of tasks returned from the repository.
  final List<TaskItem> tasks;

  /// Active visibility filter.
  final TaskFilter filter;

  /// Optional error description when [status] is [TaskStatus.failure].
  final String? errorMessage;

  /// Tasks filtered according to [filter].
  List<TaskItem> get filteredTasks => switch (filter) {
    TaskFilter.all => tasks,
    TaskFilter.active => tasks.where((t) => !t.isCompleted).toList(),
    TaskFilter.completed => tasks.where((t) => t.isCompleted).toList(),
  };

  /// Number of completed tasks.
  int get completedCount => tasks.where((t) => t.isCompleted).length;

  /// Returns a copy of this state with updated fields.
  TaskState copyWith({
    TaskStatus? status,
    List<TaskItem>? tasks,
    TaskFilter? filter,
    String? errorMessage,
    bool clearError = false,
  }) {
    return TaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, tasks, filter, errorMessage];
}
