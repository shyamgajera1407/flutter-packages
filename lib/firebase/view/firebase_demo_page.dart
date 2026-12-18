import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/firebase_demo_cubit.dart';
import '../cubit/firebase_demo_state.dart';

/// Demo screen for `firebase_auth` (create account & login) and `cloud_firestore` (add & display data).
@RoutePage()
class FirebaseDemoPage extends StatefulWidget {
  /// Creates a [FirebaseDemoPage].
  const FirebaseDemoPage({super.key});

  @override
  State<FirebaseDemoPage> createState() => _FirebaseDemoPageState();
}

class _FirebaseDemoPageState extends State<FirebaseDemoPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Auth & Firestore (Demo)')),
      body: BlocBuilder<FirebaseDemoCubit, FirebaseDemoState>(
        builder: (context, state) {
          final cubit = context.read<FirebaseDemoCubit>();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (state.statusMessage != null) ...[
                Card(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(state.statusMessage!),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Firebase Auth (Demo)',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      if (state.isLoggedIn) ...[
                        Text('Signed in as: ${state.userEmail}'),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: cubit.logout,
                          child: const Text('Logout'),
                        ),
                      ] else ...[
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            hintText: 'demo@example.com',
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Password',
                            hintText: 'Min 6 characters',
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                onPressed: state.isBusy
                                    ? null
                                    : () => cubit.createAccount(
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                      ),
                                child: const Text('Create Account'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: state.isBusy
                                    ? null
                                    : () => cubit.login(
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                      ),
                                child: const Text('Login'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Cloud Firestore (Demo)',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _titleController,
                        decoration: const InputDecoration(labelText: 'Title'),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _noteController,
                        decoration: const InputDecoration(labelText: 'Note'),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: state.isBusy
                            ? null
                            : () async {
                                await cubit.addData(
                                  title: _titleController.text,
                                  note: _noteController.text,
                                );
                                if (!mounted) return;
                                _titleController.clear();
                                _noteController.clear();
                              },
                        icon: const Icon(Icons.add),
                        label: const Text('Add Data'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (final item in state.items) ...[
                Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(item.id)),
                    title: Text(item.title),
                    subtitle: Text(item.note.isEmpty ? 'No note' : item.note),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ],
          );
        },
      ),
    );
  }
}
