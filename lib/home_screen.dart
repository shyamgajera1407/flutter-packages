import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'flutter_package.dart';

enum _DemoCategory {
  all('All'),
  state('State'),
  network('Network'),
  storage('Storage'),
  device('Device'),
  ui('UI & i18n');

  const _DemoCategory(this.label);
  final String label;
}

class _PackageDemoItem {
  const _PackageDemoItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.category,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final _DemoCategory category;
  final PageRouteInfo<Object?> route;
}

/// Home screen listing searchable, categorized package demos via `auto_route`.
@RoutePage()
class HomeScreen extends StatefulWidget {
  /// Creates a [HomeScreen].
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  _DemoCategory _selectedCategory = _DemoCategory.all;
  String _query = '';

  static const List<_PackageDemoItem> _demos = [
    _PackageDemoItem(
      title: 'flutter_bloc (BLoC)',
      subtitle: 'Event-driven TaskBloc with models & repository',
      icon: Icons.checklist_outlined,
      accentColor: Colors.indigo,
      category: _DemoCategory.state,
      route: TaskBlocRoute(),
    ),
    _PackageDemoItem(
      title: 'flutter_bloc (Cubit)',
      subtitle: 'Method-driven CounterCubit & step history',
      icon: Icons.exposure_plus_1_outlined,
      accentColor: Colors.blue,
      category: _DemoCategory.state,
      route: CounterCubitRoute(),
    ),
    _PackageDemoItem(
      title: 'webview_flutter',
      subtitle: 'Search bar, quick docs chips & in-app browser',
      icon: Icons.public_outlined,
      accentColor: Colors.teal,
      category: _DemoCategory.network,
      route: WebViewRoute(),
    ),
    _PackageDemoItem(
      title: 'dio + pretty_dio_logger',
      subtitle: 'GET fakestoreapi.com/users/5 with PrettyDioLogger',
      icon: Icons.cloud_download_outlined,
      accentColor: Colors.cyan,
      category: _DemoCategory.network,
      route: UserApiRoute(),
    ),
    _PackageDemoItem(
      title: 'hive_ce',
      subtitle: 'Local task CRUD storing id and title',
      icon: Icons.storage_outlined,
      accentColor: Colors.amber,
      category: _DemoCategory.storage,
      route: HiveTaskRoute(),
    ),
    _PackageDemoItem(
      title: 'slang',
      subtitle: 'English, Gujarati & Hindi translations',
      icon: Icons.translate_outlined,
      accentColor: Colors.deepPurple,
      category: _DemoCategory.ui,
      route: SlangRoute(),
    ),
    _PackageDemoItem(
      title: 'connectivity_plus',
      subtitle: 'Tap Wi-Fi, Bluetooth, Mobile, Ethernet or VPN icons',
      icon: Icons.wifi_tethering_outlined,
      accentColor: Colors.green,
      category: _DemoCategory.device,
      route: ConnectivityRoute(),
    ),
    _PackageDemoItem(
      title: 'flutter_spinkit',
      subtitle: '5 animated loading indicators',
      icon: Icons.hourglass_top_outlined,
      accentColor: Colors.deepOrange,
      category: _DemoCategory.ui,
      route: SpinKitRoute(),
    ),
    _PackageDemoItem(
      title: 'firebase (Auth & Firestore)',
      subtitle: 'Demo Create Account, Login & Add Data',
      icon: Icons.local_fire_department_outlined,
      accentColor: Colors.orange,
      category: _DemoCategory.storage,
      route: FirebaseDemoRoute(),
    ),
    _PackageDemoItem(
      title: 'permission_handler',
      subtitle: 'Camera & Gallery runtime permissions',
      icon: Icons.verified_user_outlined,
      accentColor: Colors.lightGreen,
      category: _DemoCategory.device,
      route: PermissionRoute(),
    ),
    _PackageDemoItem(
      title: 'device_info_plus',
      subtitle: 'Display device model, OS & hardware details',
      icon: Icons.perm_device_information_outlined,
      accentColor: Colors.blueGrey,
      category: _DemoCategory.device,
      route: DeviceInfoRoute(),
    ),
    _PackageDemoItem(
      title: 'top_snackbar_flutter',
      subtitle: 'Show Success, Info & Error top snackbars',
      icon: Icons.notifications_active_outlined,
      accentColor: Colors.pink,
      category: _DemoCategory.ui,
      route: TopSnackBarRoute(),
    ),
    _PackageDemoItem(
      title: 'image_cropper',
      subtitle: 'Pick image from Gallery, crop & save',
      icon: Icons.crop_outlined,
      accentColor: Colors.brown,
      category: _DemoCategory.device,
      route: ImageCropRoute(),
    ),
    _PackageDemoItem(
      title: 'lottie',
      subtitle: 'Local JSON animation with playback controls',
      icon: Icons.animation_outlined,
      accentColor: Colors.purple,
      category: _DemoCategory.ui,
      route: LottieRoute(),
    ),
    _PackageDemoItem(
      title: 'url_launcher',
      subtitle: 'Open email (demo@gmail.com), phone, SMS & external apps',
      icon: Icons.open_in_new_outlined,
      accentColor: Colors.deepPurpleAccent,
      category: _DemoCategory.network,
      route: UrlLauncherRoute(),
    ),
    _PackageDemoItem(
      title: 'flutter_local_notifications',
      subtitle: 'Local alerts + OneSignal push setup guide',
      icon: Icons.notifications_outlined,
      accentColor: Colors.redAccent,
      category: _DemoCategory.device,
      route: NotificationRoute(),
    ),
    _PackageDemoItem(
      title: 'flutter_secure_storage',
      subtitle: 'Encrypted key-value storage CRUD demo',
      icon: Icons.enhanced_encryption_outlined,
      accentColor: Colors.teal,
      category: _DemoCategory.storage,
      route: SecureStorageRoute(),
    ),
    _PackageDemoItem(
      title: 'local_auth',
      subtitle: 'Fingerprint, Face ID & device PIN check',
      icon: Icons.fingerprint,
      accentColor: Colors.indigoAccent,
      category: _DemoCategory.device,
      route: LocalAuthRoute(),
    ),
    _PackageDemoItem(
      title: 'pinput',
      subtitle: '3 OTP box designs (Outline, Card & Underline)',
      icon: Icons.pin_outlined,
      accentColor: Colors.deepOrange,
      category: _DemoCategory.ui,
      route: PinputRoute(),
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_PackageDemoItem> get _filteredDemos {
    final normalized = _query.trim().toLowerCase();
    return _demos.where((item) {
      final matchesCategory =
          _selectedCategory == _DemoCategory.all ||
          item.category == _selectedCategory;
      final matchesQuery =
          normalized.isEmpty ||
          item.title.toLowerCase().contains(normalized) ||
          item.subtitle.toLowerCase().contains(normalized);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final colorScheme = Theme.of(context).colorScheme;
    final filtered = _filteredDemos;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Flutter Package'),
            Text(
              '${_demos.length} MVVM + GetIt + AutoRoute demos',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                filled: true,
                fillColor: colorScheme.surfaceContainerLow,
                hintText: 'Search packages...',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _DemoCategory.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _DemoCategory.values[index];
                return ChoiceChip(
                  label: Text(category.label),
                  selected: _selectedCategory == category,
                  onSelected: (_) {
                    setState(() => _selectedCategory = category);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_outlined,
                            size: 48,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No package matched "$_query"',
                            style: Theme.of(context).textTheme.titleMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return _DemoPackageCard(
                        item: item,
                        onTap: () => context.router.push(item.route),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _DemoPackageCard extends StatelessWidget {
  const _DemoPackageCard({
    required this.item,
    required this.onTap,
  });

  final _PackageDemoItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: item.accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: item.accentColor, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            item.title,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            item.category.label,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
