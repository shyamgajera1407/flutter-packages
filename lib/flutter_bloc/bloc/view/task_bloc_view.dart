import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/task_item.dart';
import '../task_bloc/task_bloc.dart';
import '../task_bloc/task_event.dart';
import '../task_bloc/task_state.dart';

/// Route page wrapping [TaskBlocView] in a [Scaffold].
@RoutePage()
class TaskBlocPage extends StatelessWidget {
  /// Creates a [TaskBlocPage].
  const TaskBlocPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('flutter_bloc (BLoC)')),
      body: const TaskBlocView(),
    );
  }
}

/// MVVM View powered by [TaskBloc] demonstrating event-driven state updates.
class TaskBlocView extends StatefulWidget {
  /// Creates a [TaskBlocView].
  const TaskBlocView({super.key});

  @override
  State<TaskBlocView> createState() => _TaskBlocViewState();
}

class _TaskBlocViewState extends State<TaskBlocView> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submitTask() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<TaskBloc>().add(TaskAdded(text));
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocConsumer<TaskBloc, TaskState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage &&
          current.errorMessage != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.errorMessage!)),
        );
      },
      builder: (context, state) {
        final tasks = state.filteredTasks;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BLoC Pattern (Event -> Bloc -> State)',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${state.completedCount} of ${state.tasks.length} completed',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _submitTask(),
                              decoration: const InputDecoration(
                                hintText: 'Add a new task...',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FilledButton.icon(
                            onPressed: _submitTask,
                            icon: const Icon(Icons.add),
                            label: const Text('Add'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<TaskFilter>(
                segments: const [
                  ButtonSegment(value: TaskFilter.all, label: Text('All')),
                  ButtonSegment(
                    value: TaskFilter.active,
                    label: Text('Active'),
                  ),
                  ButtonSegment(
                    value: TaskFilter.completed,
                    label: Text('Done'),
                  ),
                ],
                selected: {state.filter},
                onSelectionChanged: (selection) {
                  context.read<TaskBloc>().add(
                    TaskFilterChanged(selection.first),
                  );
                },
              ),
              const SizedBox(height: 12),
              Expanded(
                child: switch (state.status) {
                  TaskStatus.initial || TaskStatus.loading => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  _ when tasks.isEmpty => Center(
                    child: Text(
                      'No tasks match this filter.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  _ => ListView.separated(
                    itemCount: tasks.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: task.isCompleted,
                            onChanged: (_) => context.read<TaskBloc>().add(
                              TaskToggled(task.id),
                            ),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          trailing: IconButton(
                            tooltip: 'Delete task',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => context.read<TaskBloc>().add(
                              TaskDeleted(task.id),
                            ),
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
    );
  }
}
