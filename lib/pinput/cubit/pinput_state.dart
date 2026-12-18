import 'package:equatable/equatable.dart';

/// Immutable state for the `pinput` 3-style OTP showcase screen.
class PinputState extends Equatable {
  const PinputState({
    this.roundedPin = '',
    this.filledPin = '',
    this.underlinePin = '',
    this.obscureText = false,
  });

  static const String demoOtp = '1234';

  final String roundedPin;
  final String filledPin;
  final String underlinePin;
  final bool obscureText;

  bool get isRoundedValid => roundedPin == demoOtp;
  bool get isFilledValid => filledPin == demoOtp;
  bool get isUnderlineValid => underlinePin == demoOtp;

  bool get hasRoundedError =>
      roundedPin.length == 4 && roundedPin != demoOtp;
  bool get hasFilledError => filledPin.length == 4 && filledPin != demoOtp;
  bool get hasUnderlineError =>
      underlinePin.length == 4 && underlinePin != demoOtp;

  PinputState copyWith({
    String? roundedPin,
    String? filledPin,
    String? underlinePin,
    bool? obscureText,
  }) {
    return PinputState(
      roundedPin: roundedPin ?? this.roundedPin,
      filledPin: filledPin ?? this.filledPin,
      underlinePin: underlinePin ?? this.underlinePin,
      obscureText: obscureText ?? this.obscureText,
    );
  }

  @override
  List<Object?> get props => [roundedPin, filledPin, underlinePin, obscureText];
}
