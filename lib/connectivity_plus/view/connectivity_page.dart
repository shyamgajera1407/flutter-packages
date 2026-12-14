import 'package:auto_route/auto_route.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/connectivity_cubit.dart';
import '../cubit/connectivity_state.dart';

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

/// Simple connectivity checker with Wi-Fi, Bluetooth, Mobile, Ethernet & VPN icons.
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
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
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
              ],
            ),
          );
        },
      ),
    );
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
