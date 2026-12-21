import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'flutter_package.dart';

/// Root MVVM application widget using `auto_route` ([AppRouter]) and `get_it` ([sl]).
class FlutterPackageApp extends StatelessWidget {
  /// Creates a [FlutterPackageApp].
  const FlutterPackageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return TranslationProvider(
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>.value(value: sl<ThemeCubit>()),
          BlocProvider<CounterCubit>(create: (_) => sl<CounterCubit>()),
          BlocProvider<TaskBloc>(
            lazy: false,
            create: (_) => sl<TaskBloc>()..add(const TasksStarted()),
          ),
          BlocProvider<WebViewCubit>(create: (_) => sl<WebViewCubit>()),
          BlocProvider<UserCubit>(create: (_) => sl<UserCubit>()),
          BlocProvider<HiveTaskCubit>(create: (_) => sl<HiveTaskCubit>()),
          BlocProvider<ConnectivityCubit>(
            create: (_) => sl<ConnectivityCubit>(),
          ),
          BlocProvider<FirebaseDemoCubit>(
            create: (_) => sl<FirebaseDemoCubit>(),
          ),
          BlocProvider<PermissionCubit>(
            create: (_) => sl<PermissionCubit>(),
          ),
          BlocProvider<DeviceInfoCubit>(
            create: (_) => sl<DeviceInfoCubit>(),
          ),
          BlocProvider<ImageCropCubit>(
            create: (_) => sl<ImageCropCubit>(),
          ),
          BlocProvider<UrlLauncherCubit>(
            create: (_) => sl<UrlLauncherCubit>(),
          ),
          BlocProvider<NotificationCubit>(
            create: (_) => sl<NotificationCubit>(),
          ),
          BlocProvider<SecureStorageCubit>(
            create: (_) => sl<SecureStorageCubit>(),
          ),
          BlocProvider<LocalAuthCubit>(
            create: (_) => sl<LocalAuthCubit>(),
          ),
          BlocProvider<PinputCubit>(
            create: (_) => sl<PinputCubit>(),
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: sl<AppInfoService>().appName,
              debugShowCheckedModeBanner: false,
              theme: ThemeData(useMaterial3: true),
              darkTheme: ThemeData(
                useMaterial3: true,
                brightness: Brightness.dark,
              ),
              themeMode: themeMode,
              routerConfig: sl<AppRouter>().config(),
            );
          },
        ),
      ),
    );
  }
}
