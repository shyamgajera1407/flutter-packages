import 'package:equatable/equatable.dart';

/// Filter options applied to the task list in the MVVM BLoC demo.
enum TaskFilter {
  /// Show all tasks regardless of completion status.
  all,

  /// Show only incomplete tasks.
  active,

  /// Show only completed tasks.
  completed,
}

/// Immutable MVVM Model representing a single task item.
class TaskItem extends Equatable {
  /// Creates a [TaskItem].
  const TaskItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  /// Unique task identifier.
  final String id;

  /// Human-readable task title.
  final String title;

  /// Whether the task has been completed.
  final bool isCompleted;

  /// Returns a copy of this task with the given fields updated.
  TaskItem copyWith({
    String? id,
    String? title,
    bool? isCompleted,
  }) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [id, title, isCompleted];
}
