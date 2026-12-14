import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/task_item.dart';
import '../repository/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

/// BLoC demonstrating event-driven MVVM state management backed by [TaskRepository].
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  /// Creates a [TaskBloc] wired to [repository].
  TaskBloc({required this._repository}) : super(const TaskState()) {
    on<TasksStarted>(_onStarted);
    on<TaskAdded>(_onAdded);
    on<TaskToggled>(_onToggled);
    on<TaskDeleted>(_onDeleted);
    on<TaskFilterChanged>(_onFilterChanged);
  }

  final TaskRepository _repository;

  Future<void> _onStarted(TasksStarted event, Emitter<TaskState> emit) async {
    emit(state.copyWith(status: TaskStatus.loading, clearError: true));
    try {
      final tasks = await _repository.fetchTasks();
      emit(state.copyWith(status: TaskStatus.loaded, tasks: tasks));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: 'Could not load tasks. Please try again.',
        ),
      );
    }
  }

  Future<void> _onAdded(TaskAdded event, Emitter<TaskState> emit) async {
    final trimmed = event.title.trim();
    if (trimmed.isEmpty) return;

    try {
      final created = await _repository.addTask(trimmed);
      emit(
        state.copyWith(
          status: TaskStatus.loaded,
          tasks: [created, ...state.tasks],
          clearError: true,
        ),
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: 'Failed to add task.',
        ),
      );
    }
  }

  Future<void> _onToggled(TaskToggled event, Emitter<TaskState> emit) async {
    try {
      final updated = await _repository.toggleTask(event.id);
      final nextTasks = state.tasks
          .map((task) => task.id == updated.id ? updated : task)
          .toList();
      emit(
        state.copyWith(
          status: TaskStatus.loaded,
          tasks: nextTasks,
          clearError: true,
        ),
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: 'Failed to update task.',
        ),
      );
    }
  }

  Future<void> _onDeleted(TaskDeleted event, Emitter<TaskState> emit) async {
    try {
      await _repository.deleteTask(event.id);
      final nextTasks = List<TaskItem>.from(state.tasks)
        ..removeWhere((task) => task.id == event.id);
      emit(
        state.copyWith(
          status: TaskStatus.loaded,
          tasks: nextTasks,
          clearError: true,
        ),
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: 'Failed to delete task.',
        ),
      );
    }
  }

  void _onFilterChanged(TaskFilterChanged event, Emitter<TaskState> emit) {
    emit(state.copyWith(filter: event.filter));
  }
}
