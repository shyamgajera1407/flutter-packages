import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/secure_storage_cubit.dart';
import '../cubit/secure_storage_state.dart';

/// Interactive screen demonstrating `flutter_secure_storage` encrypted CRUD.
@RoutePage()
class SecureStoragePage extends StatefulWidget {
  const SecureStoragePage({super.key});

  @override
  State<SecureStoragePage> createState() => _SecureStoragePageState();
}

class _SecureStoragePageState extends State<SecureStoragePage> {
  final _keyController = TextEditingController();
  final _valueController = TextEditingController();
  bool _obscureValues = false;

  @override
  void initState() {
    super.initState();
    context.read<SecureStorageCubit>().loadEntries();
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await context.read<SecureStorageCubit>().saveEntry(
      key: _keyController.text,
      value: _valueController.text,
    );
    if (!mounted) return;
    if (context.read<SecureStorageCubit>().state.errorMessage == null) {
      _keyController.clear();
      _valueController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('flutter_secure_storage Demo'),
        actions: [
          IconButton(
            tooltip: _obscureValues ? 'Show values' : 'Mask values',
            icon: Icon(
              _obscureValues
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
            onPressed: () => setState(() => _obscureValues = !_obscureValues),
          ),
          IconButton(
            tooltip: 'Reload entries',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<SecureStorageCubit>().loadEntries(),
          ),
        ],
      ),
      body: BlocBuilder<SecureStorageCubit, SecureStorageState>(
        builder: (context, state) {
          final sortedKeys = state.entries.keys.toList()..sort();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Save Encrypted Key-Value',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _keyController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Key',
                          hintText: 'e.g. auth_token',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _valueController,
                        decoration: const InputDecoration(
                          labelText: 'Secret Value',
                          hintText: 'e.g. eyJhbGciOiJIUzI1NiIs...',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: state.isBusy ? null : _save,
                              icon: const Icon(Icons.lock_outline),
                              label: const Text('Save Securely'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton.icon(
                            onPressed: state.isBusy || state.entries.isEmpty
                                ? null
                                : () => context
                                      .read<SecureStorageCubit>()
                                      .clearAll(),
                            icon: const Icon(Icons.delete_sweep_outlined),
                            label: const Text('Clear All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        state.statusMessage,
                        style: theme.textTheme.bodySmall,
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          state.errorMessage!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Stored Keys (${sortedKeys.length})',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (state.isBusy) const LinearProgressIndicator(),
              if (sortedKeys.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(
                      child: Text('No encrypted entries stored yet.'),
                    ),
                  ),
                )
              else
                ...sortedKeys.map((key) {
                  final rawValue = state.entries[key] ?? '';
                  final displayValue = _obscureValues
                      ? '*' * rawValue.length.clamp(4, 16)
                      : rawValue;

                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.vpn_key_outlined),
                      title: Text(key),
                      subtitle: Text(displayValue),
                      trailing: IconButton(
                        tooltip: 'Delete $key',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: state.isBusy
                            ? null
                            : () => context
                                  .read<SecureStorageCubit>()
                                  .deleteEntry(key),
                      ),
                    ),
                  );
                }),
            ],
          );
        },
      ),
    );
  }
}
