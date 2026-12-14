/// Sample injectable service registered as a singleton in `get_it`.
class AppInfoService {
  /// Creates an [AppInfoService].
  AppInfoService({
    this.appName = 'Flutter MVVM + BLoC + GetIt Demo',
    this.architecture = 'MVVM + flutter_bloc + get_it',
  });

  /// Display name of the application.
  final String appName;

  /// Architectural pattern label.
  final String architecture;
}
