import 'package:flutter_bloc/flutter_bloc.dart';

import '../repository/hive_task_repository.dart';
import 'hive_task_state.dart';

/// Cubit managing Hive CE task CRUD (`id` + `title`).
class HiveTaskCubit extends Cubit<HiveTaskState> {
  /// Creates a [HiveTaskCubit] backed by [_repository].
  HiveTaskCubit(this._repository) : super(const HiveTaskState());

  final HiveTaskRepository _repository;

  /// Loads all tasks from Hive CE (initializing the box if needed).
  Future<void> loadTasks({String? storagePath}) async {
    emit(state.copyWith(status: HiveTaskStatus.loading, clearError: true));
    try {
      await _repository.init(storagePath: storagePath);
      emit(
        state.copyWith(
          status: HiveTaskStatus.loaded,
          tasks: _repository.getTasks(),
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: HiveTaskStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Creates a new task with [title] and refreshes [HiveTaskState.tasks].
  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;
    try {
      await _repository.addTask(title);
      emit(
        state.copyWith(
          status: HiveTaskStatus.loaded,
          tasks: _repository.getTasks(),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: HiveTaskStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Updates the title of task [id] and refreshes [HiveTaskState.tasks].
  Future<void> updateTask(int id, String title) async {
    if (title.trim().isEmpty) return;
    try {
      await _repository.updateTask(id, title);
      emit(
        state.copyWith(
          status: HiveTaskStatus.loaded,
          tasks: _repository.getTasks(),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: HiveTaskStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Deletes task [id] and refreshes [HiveTaskState.tasks].
  Future<void> deleteTask(int id) async {
    try {
      await _repository.deleteTask(id);
      emit(
        state.copyWith(
          status: HiveTaskStatus.loaded,
          tasks: _repository.getTasks(),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: HiveTaskStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
