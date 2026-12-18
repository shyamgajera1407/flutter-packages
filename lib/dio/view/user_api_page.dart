import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';

/// Displays user #5 fetched from FakeStoreAPI using `dio` + `pretty_dio_logger`.
@RoutePage()
class UserApiPage extends StatefulWidget {
  /// Creates a [UserApiPage].
  const UserApiPage({super.key});

  @override
  State<UserApiPage> createState() => _UserApiPageState();
}

class _UserApiPageState extends State<UserApiPage> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<UserCubit>();
    if (cubit.state.status == UserStatus.initial) {
      cubit.fetchUser(userId: 5);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dio API User'),
        actions: [
          IconButton(
            tooltip: 'Reload user',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<UserCubit>().fetchUser(userId: 5),
          ),
        ],
      ),
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          return switch (state.status) {
            UserStatus.initial || UserStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            UserStatus.failure => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.errorMessage ?? 'Failed to load user.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () =>
                          context.read<UserCubit>().fetchUser(userId: 5),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
            UserStatus.loaded when state.user != null => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('#${state.user!.id}')),
                    title: Text(state.user!.name.fullName),
                    subtitle: Text('@${state.user!.username}'),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.email_outlined),
                        title: const Text('Email'),
                        subtitle: Text(state.user!.email),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.phone_outlined),
                        title: const Text('Phone'),
                        subtitle: Text(state.user!.phone),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.location_on_outlined),
                        title: const Text('Address'),
                        subtitle: Text(
                          '${state.user!.address.number} '
                          '${state.user!.address.street}, '
                          '${state.user!.address.city} '
                          '${state.user!.address.zipcode}',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
