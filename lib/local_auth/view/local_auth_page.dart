import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_auth/local_auth.dart';

import '../cubit/local_auth_cubit.dart';
import '../cubit/local_auth_state.dart';

/// Interactive screen demonstrating `local_auth` biometric & PIN authentication.
@RoutePage()
class LocalAuthPage extends StatefulWidget {
  const LocalAuthPage({super.key});

  @override
  State<LocalAuthPage> createState() => _LocalAuthPageState();
}

class _LocalAuthPageState extends State<LocalAuthPage> {
  @override
  void initState() {
    super.initState();
    context.read<LocalAuthCubit>().checkCapabilities();
  }

  String _formatBiometric(BiometricType type) {
    return switch (type) {
      BiometricType.face => 'Face',
      BiometricType.fingerprint => 'Fingerprint',
      BiometricType.iris => 'Iris',
      BiometricType.strong => 'Strong',
      BiometricType.weak => 'Weak',
    };
  }

  String _formatSupport(bool? value) {
    if (value == null) return 'Checking...';
    return value ? 'Yes' : 'No';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('local_auth Demo'),
        actions: [
          IconButton(
            tooltip: 'Recheck capabilities',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<LocalAuthCubit>().checkCapabilities(),
          ),
        ],
      ),
      body: BlocBuilder<LocalAuthCubit, LocalAuthState>(
        builder: (context, state) {
          final isBusy = state.isChecking || state.isAuthenticating;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            state.isAuthenticated
                                ? Icons.verified_user_outlined
                                : Icons.fingerprint,
                            size: 32,
                            color: state.isAuthenticated
                                ? theme.colorScheme.primary
                                : theme.colorScheme.secondary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.isAuthenticated
                                      ? 'Unlocked'
                                      : 'Locked',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  state.statusMessage,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          state.errorMessage!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Biometric only'),
                        subtitle: const Text(
                          'Disable fallback to PIN, pattern, or device passcode',
                        ),
                        value: state.biometricOnly,
                        onChanged: isBusy
                            ? null
                            : (value) => context
                                  .read<LocalAuthCubit>()
                                  .setBiometricOnly(value),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => context
                                        .read<LocalAuthCubit>()
                                        .authenticate(),
                              icon: const Icon(Icons.fingerprint),
                              label: const Text('Authenticate'),
                            ),
                          ),
                          if (state.isAuthenticated) ...[
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => context.read<LocalAuthCubit>().lock(),
                              icon: const Icon(Icons.lock_outline),
                              label: const Text('Lock'),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Device Capabilities',
                            style: theme.textTheme.titleMedium,
                          ),
                          TextButton(
                            onPressed: isBusy
                                ? null
                                : () => context
                                      .read<LocalAuthCubit>()
                                      .checkCapabilities(),
                            child: const Text('Check Capabilities'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.security_outlined),
                        title: const Text('Device Supported'),
                        trailing: Text(_formatSupport(state.isDeviceSupported)),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.biotech_outlined),
                        title: const Text('Can Check Biometrics'),
                        trailing: Text(_formatSupport(state.canCheckBiometrics)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Available Biometrics',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      if (state.availableBiometrics.isEmpty)
                        const Text('None reported on this device / simulator.')
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: state.availableBiometrics
                              .map(
                                (type) => Chip(
                                  avatar: const Icon(
                                    Icons.check_circle_outline,
                                    size: 18,
                                  ),
                                  label: Text(_formatBiometric(type)),
                                ),
                              )
                              .toList(),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
