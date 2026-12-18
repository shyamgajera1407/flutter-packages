import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart' as mui;
import 'package:pinput/pinput.dart';

import '../cubit/pinput_cubit.dart';
import '../cubit/pinput_state.dart';

/// Screen showcasing three distinct OTP box designs built with `pinput`.
@RoutePage()
class PinputPage extends StatefulWidget {
  const PinputPage({super.key});

  @override
  State<PinputPage> createState() => _PinputPageState();
}

class _PinputPageState extends State<PinputPage> {
  final _roundedController = TextEditingController();
  final _filledController = TextEditingController();
  final _underlineController = TextEditingController();

  @override
  void dispose() {
    _roundedController.dispose();
    _filledController.dispose();
    _underlineController.dispose();
    super.dispose();
  }

  void _syncControllers(PinputState state) {
    if (_roundedController.text != state.roundedPin) {
      _roundedController.text = state.roundedPin;
    }
    if (_filledController.text != state.filledPin) {
      _filledController.text = state.filledPin;
    }
    if (_underlineController.text != state.underlinePin) {
      _underlineController.text = state.underlinePin;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('pinput OTP Designs'),
        actions: [
          BlocBuilder<PinputCubit, PinputState>(
            builder: (context, state) {
              return IconButton(
                tooltip: state.obscureText ? 'Show digits' : 'Mask digits',
                icon: Icon(
                  state.obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () => context.read<PinputCubit>().toggleObscure(),
              );
            },
          ),
          IconButton(
            tooltip: 'Clear all OTP fields',
            icon: const Icon(Icons.clear_all),
            onPressed: () => context.read<PinputCubit>().clearAll(),
          ),
        ],
      ),
      body: BlocConsumer<PinputCubit, PinputState>(
        listener: (context, state) => _syncControllers(state),
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.pin_outlined,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '3 OTP Box Designs',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'Enter ${PinputState.demoOtp} to verify, or any other 4 digits to preview error state.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonal(
                        onPressed: () =>
                            context.read<PinputCubit>().fillDemoOtp(),
                        child: const Text('Fill 1234'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _OtpDesignCard(
                title: '1. Rounded Outline',
                subtitle: 'Crisp bordered boxes with focus & valid tint',
                pin: state.roundedPin,
                isValid: state.isRoundedValid,
                hasError: state.hasRoundedError,
                child: _buildRoundedPinput(context, state, colorScheme),
              ),
              const SizedBox(height: 16),
              _OtpDesignCard(
                title: '2. Soft Elevated Card',
                subtitle: 'Floating surface tiles with subtle shadow & scale',
                pin: state.filledPin,
                isValid: state.isFilledValid,
                hasError: state.hasFilledError,
                child: _buildFilledPinput(context, state, colorScheme),
              ),
              const SizedBox(height: 16),
              _OtpDesignCard(
                title: '3. Minimalist Underline',
                subtitle: 'Sleek bottom-line indicator with custom cursor bar',
                pin: state.underlinePin,
                isValid: state.isUnderlineValid,
                hasError: state.hasUnderlineError,
                child: _buildUnderlinePinput(context, state, colorScheme),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRoundedPinput(
    BuildContext context,
    PinputState state,
    ColorScheme colorScheme,
  ) {
    final defaultTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.outlineVariant,
          width: 1.5,
        ),
      ),
    );

    final focusedTheme = defaultTheme.copyDecorationWith(
      border: Border.all(color: colorScheme.primary, width: 2),
      color: colorScheme.primaryContainer.withValues(alpha: 0.25),
    );

    final submittedTheme = defaultTheme.copyDecorationWith(
      border: Border.all(
        color: state.isRoundedValid ? Colors.green : colorScheme.primary,
        width: 1.8,
      ),
      color: (state.isRoundedValid ? Colors.green : colorScheme.primary)
          .withValues(alpha: 0.1),
    );

    final errorTheme = defaultTheme.copyDecorationWith(
      border: Border.all(color: colorScheme.error, width: 2),
      color: colorScheme.errorContainer.withValues(alpha: 0.35),
    );

    return Pinput(
      key: const Key('pinput_rounded'),
      length: 4,
      controller: _roundedController,
      obscureText: state.obscureText,
      defaultPinTheme: defaultTheme,
      focusedPinTheme: focusedTheme,
      submittedPinTheme: submittedTheme,
      errorPinTheme: errorTheme,
      forceErrorState: state.hasRoundedError,
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      onChanged: (pin) => context.read<PinputCubit>().updateRoundedPin(pin),
    );
  }

  Widget _buildFilledPinput(
    BuildContext context,
    PinputState state,
    ColorScheme colorScheme,
  ) {
    final defaultTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
    );

    final focusedTheme = defaultTheme.copyDecorationWith(
      color: colorScheme.surface,
      border: Border.all(color: colorScheme.secondary, width: 2),
      boxShadow: [
        BoxShadow(
          color: colorScheme.secondary.withValues(alpha: 0.22),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );

    final submittedTheme = defaultTheme.copyDecorationWith(
      color: (state.isFilledValid ? Colors.green : colorScheme.secondary)
          .withValues(alpha: 0.14),
      border: Border.all(
        color: state.isFilledValid ? Colors.green : colorScheme.secondary,
        width: 1.5,
      ),
    );

    final errorTheme = defaultTheme.copyDecorationWith(
      color: colorScheme.errorContainer.withValues(alpha: 0.45),
      border: Border.all(color: colorScheme.error, width: 2),
    );

    return Pinput(
      key: const Key('pinput_filled'),
      length: 4,
      controller: _filledController,
      obscureText: state.obscureText,
      pinAnimationType: PinAnimationType.scale,
      defaultPinTheme: defaultTheme,
      focusedPinTheme: focusedTheme,
      submittedPinTheme: submittedTheme,
      errorPinTheme: errorTheme,
      forceErrorState: state.hasFilledError,
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      onChanged: (pin) => context.read<PinputCubit>().updateFilledPin(pin),
    );
  }

  Widget _buildUnderlinePinput(
    BuildContext context,
    PinputState state,
    ColorScheme colorScheme,
  ) {
    final defaultTheme = PinTheme(
      width: 52,
      height: 56,
      textStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colorScheme.outlineVariant, width: 2),
        ),
      ),
    );

    final focusedTheme = defaultTheme.copyDecorationWith(
      border: Border(
        bottom: BorderSide(color: colorScheme.tertiary, width: 3),
      ),
    );

    final submittedTheme = defaultTheme.copyDecorationWith(
      border: Border(
        bottom: BorderSide(
          color: state.isUnderlineValid ? Colors.green : colorScheme.tertiary,
          width: 3,
        ),
      ),
    );

    final errorTheme = defaultTheme.copyDecorationWith(
      border: Border(
        bottom: BorderSide(color: colorScheme.error, width: 3),
      ),
    );

    return Pinput(
      key: const Key('pinput_underline'),
      length: 4,
      controller: _underlineController,
      obscureText: state.obscureText,
      defaultPinTheme: defaultTheme,
      focusedPinTheme: focusedTheme,
      submittedPinTheme: submittedTheme,
      errorPinTheme: errorTheme,
      forceErrorState: state.hasUnderlineError,
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            width: 22,
            height: 2,
            color: colorScheme.tertiary,
          ),
        ],
      ),
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      onChanged: (pin) => context.read<PinputCubit>().updateUnderlinePin(pin),
    );
  }
}

class _OtpDesignCard extends StatelessWidget {
  const _OtpDesignCard({
    required this.title,
    required this.subtitle,
    required this.pin,
    required this.isValid,
    required this.hasError,
    required this.child,
  });

  final String title;
  final String subtitle;
  final String pin;
  final bool isValid;
  final bool hasError;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(subtitle, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                if (isValid)
                  const Chip(
                    avatar: Icon(Icons.check_circle, color: Colors.green, size: 18),
                    label: Text('Verified'),
                  )
                else if (hasError)
                  Chip(
                    avatar: Icon(
                      Icons.error_outline,
                      color: colorScheme.error,
                      size: 18,
                    ),
                    label: const Text('Try 1234'),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: Localizations.override(
                context: context,
                delegates: const [mui.DefaultMaterialLocalizations.delegate],
                child: mui.Material(
                  type: mui.MaterialType.transparency,
                  child: child,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                pin.isEmpty ? 'Entered: —' : 'Entered: $pin',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
