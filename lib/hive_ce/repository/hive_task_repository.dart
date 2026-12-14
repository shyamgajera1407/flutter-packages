import 'package:hive_ce_flutter/hive_flutter.dart';

import '../models/hive_task.dart';

/// Hive CE repository providing CRUD operations for [HiveTask] (`id` + `title`).
class HiveTaskRepository {
  /// Default Hive box name.
  static const String boxName = 'tasks_box';

  Box<String>? _box;

  /// Initializes Hive CE and opens [boxName].
  ///
  /// Pass [storagePath] in unit/widget tests; leave `null` in app runtime to
  /// use `Hive.initFlutter()`.
  Future<void> init({String? storagePath}) async {
    if (storagePath != null) {
      Hive.init(storagePath);
    } else {
      await Hive.initFlutter();
    }

    _box = Hive.isBoxOpen(boxName)
        ? Hive.box<String>(boxName)
        : await Hive.openBox<String>(boxName);
  }

  Box<String> get _requireBox {
    final box = _box;
    if (box == null || !box.isOpen) {
      throw StateError(
        'HiveTaskRepository.init() must be called before accessing tasks.',
      );
    }
    return box;
  }

  /// Returns all stored tasks sorted by newest [HiveTask.id] first.
  List<HiveTask> getTasks() {
    final box = _requireBox;
    final tasks = box.keys
        .whereType<int>()
        .map((id) => HiveTask(id: id, title: box.get(id) ?? ''))
        .toList();
    tasks.sort((a, b) => b.id.compareTo(a.id));
    return tasks;
  }

  /// Adds a new task with [title] and returns the created [HiveTask] with its `id`.
  Future<HiveTask> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Task title cannot be empty.');
    }
    final id = await _requireBox.add(trimmed);
    return HiveTask(id: id, title: trimmed);
  }

  /// Updates the title of the task matching [id].
  Future<HiveTask> updateTask(int id, String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Task title cannot be empty.');
    }
    final box = _requireBox;
    if (!box.containsKey(id)) {
      throw StateError('Task with id $id not found.');
    }
    await box.put(id, trimmed);
    return HiveTask(id: id, title: trimmed);
  }

  /// Deletes the task matching [id].
  Future<void> deleteTask(int id) async {
    await _requireBox.delete(id);
  }

  /// Closes the underlying Hive box if open.
  Future<void> close() async {
    if (_box?.isOpen ?? false) {
      await _box!.close();
    }
    _box = null;
  }
}
