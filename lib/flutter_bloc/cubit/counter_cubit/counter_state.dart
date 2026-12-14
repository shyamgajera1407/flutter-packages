import 'package:equatable/equatable.dart';

/// Immutable state managed by [CounterCubit].
class CounterState extends Equatable {
  /// Creates a [CounterState].
  const CounterState({
    this.count = 0,
    this.step = 1,
    this.history = const [0],
  });

  /// Current counter value.
  final int count;

  /// Step size added or subtracted on each action.
  final int step;

  /// Recent counter values (most recent last, capped to 6 entries).
  final List<int> history;

  /// Returns a copy of this state with updated fields.
  CounterState copyWith({
    int? count,
    int? step,
    List<int>? history,
  }) {
    return CounterState(
      count: count ?? this.count,
      step: step ?? this.step,
      history: history ?? this.history,
    );
  }

  @override
  List<Object?> get props => [count, step, history];
}
