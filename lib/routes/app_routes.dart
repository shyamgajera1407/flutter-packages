import 'package:auto_route/auto_route.dart';

import '../connectivity_plus/connectivity_plus.dart';
import '../device_info_plus/device_info_plus.dart';
import '../dio/dio.dart';
import '../firebase/firebase.dart';
import '../flutter_bloc/flutter_bloc.dart';
import '../flutter_secure_storage/flutter_secure_storage.dart';
import '../flutter_spinkit/flutter_spinkit.dart';
import '../hive_ce/hive_ce.dart';
import '../home_screen.dart';
import '../image_cropper/image_cropper.dart';
import '../local_auth/local_auth.dart';
import '../lottie/lottie.dart';
import '../notification/notification.dart';
import '../permission_handler/permission_handler.dart';
import '../pinput/pinput.dart';
import '../slang/slang.dart';
import '../top_snackbar_flutter/top_snackbar_flutter.dart';
import '../url_launcher/url_launcher.dart';
import '../webview_flutter/webview_flutter.dart';

part 'app_routes.gr.dart';

/// Application router managing navigation across all package demo screens.
@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeRoute.page, initial: true),
    AutoRoute(page: TaskBlocRoute.page),
    AutoRoute(page: CounterCubitRoute.page),
    AutoRoute(page: WebViewRoute.page),
    AutoRoute(page: UserApiRoute.page),
    AutoRoute(page: HiveTaskRoute.page),
    AutoRoute(page: SlangRoute.page),
    AutoRoute(page: ConnectivityRoute.page),
    AutoRoute(page: SpinKitRoute.page),
    AutoRoute(page: FirebaseDemoRoute.page),
    AutoRoute(page: PermissionRoute.page),
    AutoRoute(page: DeviceInfoRoute.page),
    AutoRoute(page: TopSnackBarRoute.page),
    AutoRoute(page: ImageCropRoute.page),
    AutoRoute(page: LottieRoute.page),
    AutoRoute(page: UrlLauncherRoute.page),
    AutoRoute(page: NotificationRoute.page),
    AutoRoute(page: SecureStorageRoute.page),
    AutoRoute(page: LocalAuthRoute.page),
    AutoRoute(page: PinputRoute.page),
  ];
}
