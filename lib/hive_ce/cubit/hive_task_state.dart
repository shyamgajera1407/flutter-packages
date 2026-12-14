import 'package:equatable/equatable.dart';

import '../models/hive_task.dart';

/// Lifecycle status for [HiveTaskCubit].
enum HiveTaskStatus {
  /// Initial state before loading tasks.
  initial,

  /// Operation in progress.
  loading,

  /// Tasks loaded from Hive CE.
  loaded,

  /// An error occurred; see [HiveTaskState.errorMessage].
  failure,
}

/// Immutable state exposed by [HiveTaskCubit].
class HiveTaskState extends Equatable {
  /// Creates a [HiveTaskState].
  const HiveTaskState({
    this.status = HiveTaskStatus.initial,
    this.tasks = const [],
    this.errorMessage,
  });

  /// Current status.
  final HiveTaskStatus status;

  /// All tasks stored in Hive CE.
  final List<HiveTask> tasks;

  /// Optional error description.
  final String? errorMessage;

  /// Returns a copy of this state with updated fields.
  HiveTaskState copyWith({
    HiveTaskStatus? status,
    List<HiveTask>? tasks,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HiveTaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, tasks, errorMessage];
}
