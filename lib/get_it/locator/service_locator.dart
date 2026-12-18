import 'package:get_it/get_it.dart';

import '../../connectivity_plus/connectivity_plus.dart';
import '../../device_info_plus/device_info_plus.dart';
import '../../dio/dio.dart';
import '../../firebase/firebase.dart';
import '../../flutter_bloc/flutter_bloc.dart';
import '../../flutter_secure_storage/flutter_secure_storage.dart';
import '../../hive_ce/hive_ce.dart';
import '../../image_cropper/image_cropper.dart';
import '../../local_auth/local_auth.dart';
import '../../notification/notification.dart';
import '../../permission_handler/permission_handler.dart';
import '../../pinput/pinput.dart';
import '../../routes/app_routes.dart';
import '../../url_launcher/url_launcher.dart';
import '../../webview_flutter/webview_flutter.dart';
import '../services/app_info_service.dart';

/// Global [GetIt] service locator instance.
final GetIt sl = GetIt.instance;

/// Registers all repositories, services, Cubits, and BLoCs in [sl].
///
/// Pass a custom [taskRepository] to override the default [InMemoryTaskRepository]
/// (for example in unit or widget tests).
Future<void> setupServiceLocator({TaskRepository? taskRepository}) async {
  if (!sl.isRegistered<AppInfoService>()) {
    sl.registerSingleton<AppInfoService>(AppInfoService());
  }

  if (!sl.isRegistered<TaskRepository>()) {
    sl.registerLazySingleton<TaskRepository>(
      () => taskRepository ?? InMemoryTaskRepository(),
    );
  }

  if (!sl.isRegistered<ThemeCubit>()) {
    sl.registerLazySingleton<ThemeCubit>(ThemeCubit.new);
  }

  if (!sl.isRegistered<CounterCubit>()) {
    sl.registerFactory<CounterCubit>(CounterCubit.new);
  }

  if (!sl.isRegistered<TaskBloc>()) {
    sl.registerFactory<TaskBloc>(
      () => TaskBloc(repository: sl<TaskRepository>()),
    );
  }

  if (!sl.isRegistered<WebViewCubit>()) {
    sl.registerFactory<WebViewCubit>(WebViewCubit.new);
  }

  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(DioClient.new);
  }

  if (!sl.isRegistered<UserApiService>()) {
    sl.registerLazySingleton<UserApiService>(
      () => UserApiService(sl<DioClient>()),
    );
  }

  if (!sl.isRegistered<UserCubit>()) {
    sl.registerFactory<UserCubit>(() => UserCubit(sl<UserApiService>()));
  }

  if (!sl.isRegistered<HiveTaskRepository>()) {
    sl.registerLazySingleton<HiveTaskRepository>(HiveTaskRepository.new);
  }

  if (!sl.isRegistered<HiveTaskCubit>()) {
    sl.registerFactory<HiveTaskCubit>(
      () => HiveTaskCubit(sl<HiveTaskRepository>()),
    );
  }

  if (!sl.isRegistered<ConnectivityCubit>()) {
    sl.registerFactory<ConnectivityCubit>(ConnectivityCubit.new);
  }

  if (!sl.isRegistered<AppRouter>()) {
    sl.registerLazySingleton<AppRouter>(AppRouter.new);
  }

  if (!sl.isRegistered<FirebaseDemoCubit>()) {
    sl.registerFactory<FirebaseDemoCubit>(FirebaseDemoCubit.new);
  }

  if (!sl.isRegistered<PermissionCubit>()) {
    sl.registerFactory<PermissionCubit>(PermissionCubit.new);
  }

  if (!sl.isRegistered<DeviceInfoCubit>()) {
    sl.registerFactory<DeviceInfoCubit>(DeviceInfoCubit.new);
  }

  if (!sl.isRegistered<ImageCropCubit>()) {
    sl.registerFactory<ImageCropCubit>(ImageCropCubit.new);
  }

  if (!sl.isRegistered<UrlLauncherCubit>()) {
    sl.registerFactory<UrlLauncherCubit>(UrlLauncherCubit.new);
  }

  if (!sl.isRegistered<LocalNotificationService>()) {
    sl.registerLazySingleton<LocalNotificationService>(
      LocalNotificationService.new,
    );
  }

  if (!sl.isRegistered<NotificationCubit>()) {
    sl.registerFactory<NotificationCubit>(
      () => NotificationCubit(service: sl<LocalNotificationService>()),
    );
  }

  if (!sl.isRegistered<SecureStorageService>()) {
    sl.registerLazySingleton<SecureStorageService>(SecureStorageService.new);
  }

  if (!sl.isRegistered<SecureStorageCubit>()) {
    sl.registerFactory<SecureStorageCubit>(
      () => SecureStorageCubit(service: sl<SecureStorageService>()),
    );
  }

  if (!sl.isRegistered<LocalAuthService>()) {
    sl.registerLazySingleton<LocalAuthService>(LocalAuthService.new);
  }

  if (!sl.isRegistered<LocalAuthCubit>()) {
    sl.registerFactory<LocalAuthCubit>(
      () => LocalAuthCubit(service: sl<LocalAuthService>()),
    );
  }

  if (!sl.isRegistered<PinputCubit>()) {
    sl.registerFactory<PinputCubit>(PinputCubit.new);
  }
}

/// Resets all registrations in [sl], useful between tests.
Future<void> resetServiceLocator() => sl.reset();
