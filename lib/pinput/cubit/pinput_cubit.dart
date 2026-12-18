import 'package:flutter_bloc/flutter_bloc.dart';

import 'pinput_state.dart';

/// Manages the three OTP field values and display options on [PinputPage].
class PinputCubit extends Cubit<PinputState> {
  PinputCubit() : super(const PinputState());

  /// Updates the Rounded Outline OTP value.
  void updateRoundedPin(String pin) {
    emit(state.copyWith(roundedPin: pin));
  }

  /// Updates the Soft Elevated Card OTP value.
  void updateFilledPin(String pin) {
    emit(state.copyWith(filledPin: pin));
  }

  /// Updates the Minimalist Underline OTP value.
  void updateUnderlinePin(String pin) {
    emit(state.copyWith(underlinePin: pin));
  }

  /// Toggles masking characters across all three OTP inputs.
  void toggleObscure() {
    emit(state.copyWith(obscureText: !state.obscureText));
  }

  /// Populates all three OTP boxes with [PinputState.demoOtp].
  void fillDemoOtp() {
    emit(
      state.copyWith(
        roundedPin: PinputState.demoOtp,
        filledPin: PinputState.demoOtp,
        underlinePin: PinputState.demoOtp,
      ),
    );
  }

  /// Clears all three OTP boxes.
  void clearAll() {
    emit(
      state.copyWith(
        roundedPin: '',
        filledPin: '',
        underlinePin: '',
      ),
    );
  }
}
