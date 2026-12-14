import 'package:equatable/equatable.dart';

import '../models/task_item.dart';

/// Base class for events handled by [TaskBloc].
sealed class TaskEvent extends Equatable {
  /// Creates a [TaskEvent].
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

/// Loads the initial list of tasks from the repository.
final class TasksStarted extends TaskEvent {
  /// Creates a [TasksStarted] event.
  const TasksStarted();
}

/// Adds a new task with [title].
final class TaskAdded extends TaskEvent {
  /// Creates a [TaskAdded] event.
  const TaskAdded(this.title);

  /// Title for the new task.
  final String title;

  @override
  List<Object?> get props => [title];
}

/// Toggles completion status for the task with [id].
final class TaskToggled extends TaskEvent {
  /// Creates a [TaskToggled] event.
  const TaskToggled(this.id);

  /// Identifier of the task to toggle.
  final String id;

  @override
  List<Object?> get props => [id];
}

/// Deletes the task with [id].
final class TaskDeleted extends TaskEvent {
  /// Creates a [TaskDeleted] event.
  const TaskDeleted(this.id);

  /// Identifier of the task to delete.
  final String id;

  @override
  List<Object?> get props => [id];
}

/// Changes the active [TaskFilter] applied to the visible task list.
final class TaskFilterChanged extends TaskEvent {
  /// Creates a [TaskFilterChanged] event.
  const TaskFilterChanged(this.filter);

  /// Selected filter.
  final TaskFilter filter;

  @override
  List<Object?> get props => [filter];
}
