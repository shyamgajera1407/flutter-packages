import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/hive_task_cubit.dart';
import '../cubit/hive_task_state.dart';
import '../models/hive_task.dart';

/// Task CRUD view backed by `hive_ce` displaying each task's `id` and `title`.
@RoutePage()
class HiveTaskPage extends StatefulWidget {
  /// Creates a [HiveTaskPage].
  const HiveTaskPage({super.key});

  @override
  State<HiveTaskPage> createState() => _HiveTaskPageState();
}

class _HiveTaskPageState extends State<HiveTaskPage> {
  final TextEditingController _titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<HiveTaskCubit>();
    if (cubit.state.status == HiveTaskStatus.initial) {
      cubit.loadTasks();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _submitAdd() async {
    final text = _titleController.text.trim();
    if (text.isEmpty) return;
    await context.read<HiveTaskCubit>().addTask(text);
    if (!mounted) return;
    _titleController.clear();
  }

  Future<void> _showEditDialog(HiveTask task) async {
    final editController = TextEditingController(text: task.title);
    final updatedTitle = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Edit Task #${task.id}'),
        content: TextField(
          controller: editController,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Task title'),
          onSubmitted: (value) => Navigator.of(dialogContext).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(editController.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    editController.dispose();

    if (updatedTitle != null && updatedTitle.trim().isNotEmpty && mounted) {
      await context.read<HiveTaskCubit>().updateTask(task.id, updatedTitle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hive CE Tasks')),
      body: BlocConsumer<HiveTaskCubit, HiveTaskState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage &&
            current.errorMessage != null,
        listener: (context, state) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _titleController,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submitAdd(),
                        decoration: const InputDecoration(
                          hintText: 'Enter task title...',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: _submitAdd,
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: switch (state.status) {
                    HiveTaskStatus.loading => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    _ when state.tasks.isEmpty => const Center(
                      child: Text('No tasks yet. Add one above.'),
                    ),
                    _ => ListView.separated(
                      itemCount: state.tasks.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final task = state.tasks[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Text('#${task.id}'),
                            ),
                            title: Text(task.title),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Edit task',
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: () => _showEditDialog(task),
                                ),
                                IconButton(
                                  tooltip: 'Delete task',
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => context
                                      .read<HiveTaskCubit>()
                                      .deleteTask(task.id),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
