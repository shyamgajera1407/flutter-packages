import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit controlling the active [ThemeMode] across the application.
class ThemeCubit extends Cubit<ThemeMode> {
  /// Creates a [ThemeCubit] defaulting to [ThemeMode.system].
  ThemeCubit([super.initialMode = ThemeMode.system]);

  /// Switches between light and dark mode based on [currentBrightness].
  void toggle(Brightness currentBrightness) {
    emit(
      currentBrightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  /// Explicitly sets the [ThemeMode].
  void setThemeMode(ThemeMode mode) => emit(mode);
}
