# pinput Module

Demonstrates three distinct 4-digit OTP box designs in one screen using `pinput` with `flutter_bloc` (`Cubit`), `get_it`, and `auto_route`.

## OTP Box Styles Included

1. **Rounded Outline** — Bordered Material 3 rounded boxes with focus, verified, and error states.
2. **Soft Elevated Card** — Filled surface tiles with subtle drop shadow and scale animation.
3. **Minimalist Underline** — Bottom-border OTP boxes with a custom animated cursor bar.

## Structure

- `cubit/pinput_state.dart`: Holds the three OTP values (`demoOtp = '1234'`) and `obscureText` toggle.
- `cubit/pinput_cubit.dart`: Updates each OTP field, fills demo OTP, toggles digit masking, and clears all fields.
- `view/pinput_page.dart`: Renders all three `Pinput` designs with live status badges.
- `pinput.dart`: Barrel export for the module.
