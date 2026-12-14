import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_state.dart';

/// Cubit demonstrating simple method-driven MVVM state management.
///
/// Unlike [Bloc], a [Cubit] exposes methods directly instead of dispatching
/// event objects, making it ideal for straightforward synchronous UI state.
class CounterCubit extends Cubit<CounterState> {
  /// Creates a [CounterCubit] with an optional [initialState].
  CounterCubit([CounterState? initialState])
    : super(initialState ?? const CounterState());

  static const int _maxHistoryLength = 6;

  /// Increments [CounterState.count] by [CounterState.step].
  void increment() => _applyValue(state.count + state.step);

  /// Decrements [CounterState.count] by [CounterState.step].
  void decrement() => _applyValue(state.count - state.step);

  /// Updates the step size used for increment and decrement operations.
  void setStep(int step) {
    if (step <= 0 || step == state.step) return;
    emit(state.copyWith(step: step));
  }

  /// Resets the counter back to `0` while keeping the selected step.
  void reset() {
    emit(CounterState(count: 0, step: state.step, history: const [0]));
  }

  void _applyValue(int nextCount) {
    final updatedHistory = [...state.history, nextCount];
    if (updatedHistory.length > _maxHistoryLength) {
      updatedHistory.removeRange(
        0,
        updatedHistory.length - _maxHistoryLength,
      );
    }
    emit(state.copyWith(count: nextCount, history: updatedHistory));
  }
}
