import 'package:auto_route/auto_route.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/connectivity_cubit.dart';
import '../cubit/connectivity_state.dart';
import '../models/wifi_details.dart';

class _ConnectivityOption {
  const _ConnectivityOption({
    required this.result,
    required this.label,
    required this.icon,
  });

  final ConnectivityResult result;
  final String label;
  final IconData icon;
}

/// Connectivity checker with icons plus connected Wi-Fi network details.
@RoutePage()
class ConnectivityPage extends StatelessWidget {
  /// Creates a [ConnectivityPage].
  const ConnectivityPage({super.key});

  static const List<_ConnectivityOption> _options = [
    _ConnectivityOption(
      result: ConnectivityResult.wifi,
      label: 'Wi-Fi',
      icon: Icons.wifi,
    ),
    _ConnectivityOption(
      result: ConnectivityResult.bluetooth,
      label: 'Bluetooth',
      icon: Icons.bluetooth,
    ),
    _ConnectivityOption(
      result: ConnectivityResult.mobile,
      label: 'Mobile',
      icon: Icons.signal_cellular_alt,
    ),
    _ConnectivityOption(
      result: ConnectivityResult.ethernet,
      label: 'Ethernet',
      icon: Icons.settings_ethernet,
    ),
    _ConnectivityOption(
      result: ConnectivityResult.vpn,
      label: 'VPN',
      icon: Icons.vpn_key_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Connectivity Check')),
      body: BlocBuilder<ConnectivityCubit, ConnectivityState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      if (state.isChecking)
                        const CircularProgressIndicator()
                      else
                        Icon(
                          state.results.any(
                                (r) => r != ConnectivityResult.none,
                              )
                              ? Icons.check_circle_outline
                              : Icons.wifi_off,
                          size: 40,
                          color: colorScheme.primary,
                        ),
                      const SizedBox(height: 12),
                      Text(
                        state.statusMessage,
                        style: textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  for (final option in _options)
                    _ConnectivityIconTile(
                      option: option,
                      isActive: state.isActive(option.result),
                      isSelected: state.selectedTarget == option.result,
                      onTap: () => context.read<ConnectivityCubit>().checkNow(
                        target: option.result,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: state.isChecking
                    ? null
                    : () => context.read<ConnectivityCubit>().checkNow(),
                icon: const Icon(Icons.refresh),
                label: const Text('Check All'),
              ),
              if (state.wifiDetails != null) ...[
                const SizedBox(height: 20),
                _WifiDetailsCard(details: state.wifiDetails!),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _WifiDetailsCard extends StatelessWidget {
  const _WifiDetailsCard({required this.details});

  final WifiDetails details;

  @override
  Widget build(BuildContext context) {
    final rows = <({String label, String value, IconData icon})>[
      (
        label: 'Wi-Fi Name (SSID)',
        value: _displayValue(details.name),
        icon: Icons.wifi,
      ),
      (
        label: 'Password',
        value: details.passwordNote,
        icon: Icons.lock_outline,
      ),
      (
        label: 'IPv4 Address',
        value: _displayValue(details.ip),
        icon: Icons.lan_outlined,
      ),
      (
        label: 'Gateway IP',
        value: _displayValue(details.gateway),
        icon: Icons.router_outlined,
      ),
      (
        label: 'Subnet Mask',
        value: _displayValue(details.submask),
        icon: Icons.hub_outlined,
      ),
      (
        label: 'BSSID (MAC)',
        value: _displayValue(details.bssid),
        icon: Icons.devices_other_outlined,
      ),
      (
        label: 'Broadcast IP',
        value: _displayValue(details.broadcast),
        icon: Icons.cell_tower_outlined,
      ),
      (
        label: 'IPv6 Address',
        value: _displayValue(details.ipv6),
        icon: Icons.dns_outlined,
      ),
    ];

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Connected Wi-Fi Details',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            ListTile(
              leading: Icon(rows[i].icon),
              title: Text(rows[i].label),
              subtitle: Text(rows[i].value),
            ),
          ],
        ],
      ),
    );
  }

  static String _displayValue(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Unavailable';
    }
    return value;
  }
}

class _ConnectivityIconTile extends StatelessWidget {
  const _ConnectivityIconTile({
    required this.option,
    required this.isActive,
    required this.isSelected,
    required this.onTap,
  });

  final _ConnectivityOption option;
  final bool isActive;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final background = isActive
        ? colorScheme.primaryContainer
        : colorScheme.surfaceContainerLow;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 96,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              option.icon,
              size: 32,
              color: isActive
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 8),
            Text(option.label, style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
      ),
    );
  }
}
