import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'flutter_package.dart';

class _PackageDemoItem {
  const _PackageDemoItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final PageRouteInfo<Object?> route;
}

/// Home screen listing buttons to open each package demo via `auto_route`.
@RoutePage()
class HomeScreen extends StatelessWidget {
  /// Creates a [HomeScreen].
  const HomeScreen({super.key});

  static const List<_PackageDemoItem> _demos = [
    _PackageDemoItem(
      title: 'flutter_bloc (BLoC)',
      subtitle: 'Event-driven TaskBloc with models & repository',
      icon: Icons.checklist_outlined,
      route: TaskBlocRoute(),
    ),
    _PackageDemoItem(
      title: 'flutter_bloc (Cubit)',
      subtitle: 'Method-driven CounterCubit & step history',
      icon: Icons.exposure_plus_1_outlined,
      route: CounterCubitRoute(),
    ),
    _PackageDemoItem(
      title: 'webview_flutter',
      subtitle: 'Search bar, quick docs chips & in-app browser',
      icon: Icons.public_outlined,
      route: WebViewRoute(),
    ),
    _PackageDemoItem(
      title: 'dio + pretty_dio_logger',
      subtitle: 'GET fakestoreapi.com/users/5 with PrettyDioLogger',
      icon: Icons.cloud_download_outlined,
      route: UserApiRoute(),
    ),
    _PackageDemoItem(
      title: 'hive_ce',
      subtitle: 'Local task CRUD storing id and title',
      icon: Icons.storage_outlined,
      route: HiveTaskRoute(),
    ),
    _PackageDemoItem(
      title: 'slang',
      subtitle: 'English, Gujarati & Hindi translations',
      icon: Icons.translate_outlined,
      route: SlangRoute(),
    ),
    _PackageDemoItem(
      title: 'connectivity_plus',
      subtitle: 'Tap Wi-Fi, Bluetooth, Mobile, Ethernet or VPN icons',
      icon: Icons.wifi_tethering_outlined,
      route: ConnectivityRoute(),
    ),
    _PackageDemoItem(
      title: 'flutter_spinkit',
      subtitle: '5 animated loading indicators',
      icon: Icons.hourglass_top_outlined,
      route: SpinKitRoute(),
    ),
    _PackageDemoItem(
      title: 'firebase (Auth & Firestore)',
      subtitle: 'Demo Create Account, Login & Add Data',
      icon: Icons.local_fire_department_outlined,
      route: FirebaseDemoRoute(),
    ),
    _PackageDemoItem(
      title: 'permission_handler',
      subtitle: 'Camera & Gallery runtime permissions',
      icon: Icons.verified_user_outlined,
      route: PermissionRoute(),
    ),
    _PackageDemoItem(
      title: 'device_info_plus',
      subtitle: 'Display device model, OS & hardware details',
      icon: Icons.perm_device_information_outlined,
      route: DeviceInfoRoute(),
    ),
    _PackageDemoItem(
      title: 'top_snackbar_flutter',
      subtitle: 'Show Success, Info & Error top snackbars',
      icon: Icons.notifications_active_outlined,
      route: TopSnackBarRoute(),
    ),
    _PackageDemoItem(
      title: 'image_cropper',
      subtitle: 'Pick image from Gallery, crop & save',
      icon: Icons.crop_outlined,
      route: ImageCropRoute(),
    ),
    _PackageDemoItem(
      title: 'lottie',
      subtitle: 'Local JSON animation with playback controls',
      icon: Icons.animation_outlined,
      route: LottieRoute(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Package'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => context.read<ThemeCubit>().toggle(brightness),
            icon: Icon(
              brightness == Brightness.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _demos.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = _demos[index];
          return FilledButton.tonal(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.centerLeft,
            ),
            onPressed: () => context.router.push(item.route),
            child: Row(
              children: [
                Icon(item.icon, size: 28),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          );
        },
      ),
    );
  }
}
