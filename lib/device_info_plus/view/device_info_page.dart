import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/device_info_cubit.dart';
import '../cubit/device_info_state.dart';

/// Displays platform device details fetched via `device_info_plus`.
@RoutePage()
class DeviceInfoPage extends StatefulWidget {
  /// Creates a [DeviceInfoPage].
  const DeviceInfoPage({super.key});

  @override
  State<DeviceInfoPage> createState() => _DeviceInfoPageState();
}

class _DeviceInfoPageState extends State<DeviceInfoPage> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<DeviceInfoCubit>();
    if (cubit.state.status == DeviceInfoStatus.initial) {
      cubit.loadDeviceInfo();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Details'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<DeviceInfoCubit>().loadDeviceInfo(),
          ),
        ],
      ),
      body: BlocBuilder<DeviceInfoCubit, DeviceInfoState>(
        builder: (context, state) {
          return switch (state.status) {
            DeviceInfoStatus.initial || DeviceInfoStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            DeviceInfoStatus.failure => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  state.errorMessage ?? 'Could not load device details.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            DeviceInfoStatus.loaded => ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.details.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final entry = state.details.entries.elementAt(index);
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.perm_device_information_outlined),
                    title: Text(entry.key),
                    subtitle: Text(entry.value),
                  ),
                );
              },
            ),
          };
        },
      ),
    );
  }
}
