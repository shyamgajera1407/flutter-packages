import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/notification_cubit.dart';
import '../cubit/notification_state.dart';

/// Demo screen sending local notifications via `flutter_local_notifications`.
@RoutePage()
class NotificationPage extends StatefulWidget {
  /// Creates a [NotificationPage].
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final TextEditingController _titleController = TextEditingController(
    text: 'Hello Flutter',
  );
  final TextEditingController _bodyController = TextEditingController(
    text: 'This is a local notification demo.',
  );

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Local Notifications')),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          final cubit = context.read<NotificationCubit>();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        state.statusMessage,
                        style: Theme.of(context).textTheme.titleSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sent count: ${state.sentCount}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Notification Title',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _bodyController,
                decoration: const InputDecoration(
                  labelText: 'Notification Body',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: state.isBusy
                    ? null
                    : () => cubit.sendNotification(
                        title: _titleController.text,
                        body: _bodyController.text,
                      ),
                icon: const Icon(Icons.notifications_active_outlined),
                label: const Text('Send Local Notification'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: state.isBusy ? null : cubit.cancelAll,
                icon: const Icon(Icons.clear_all),
                label: const Text('Clear All Notifications'),
              ),
              const SizedBox(height: 20),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.cloud_queue_outlined),
                  title: Text('Push Notifications (OneSignal)'),
                  subtitle: Text(
                    'See lib/notification/ONESIGNAL.md for full onesignal_flutter setup and usage.',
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
