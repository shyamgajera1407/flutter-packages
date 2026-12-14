import 'package:equatable/equatable.dart';

/// Minimal task model storing only [id] and [title] in Hive CE.
class HiveTask extends Equatable {
  /// Creates a [HiveTask].
  const HiveTask({
    required this.id,
    required this.title,
  });

  /// Auto-generated Hive integer key.
  final int id;

  /// Task title.
  final String title;

  /// Returns a copy of this task with updated fields.
  HiveTask copyWith({
    int? id,
    String? title,
  }) {
    return HiveTask(
      id: id ?? this.id,
      title: title ?? this.title,
    );
  }

  @override
  List<Object?> get props => [id, title];
}
