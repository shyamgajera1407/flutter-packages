import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../counter_cubit/counter_cubit.dart';
import '../counter_cubit/counter_state.dart';

/// Route page wrapping [CounterCubitView] in a [Scaffold].
@RoutePage()
class CounterCubitPage extends StatelessWidget {
  /// Creates a [CounterCubitPage].
  const CounterCubitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('flutter_bloc (Cubit)')),
      body: const CounterCubitView(),
    );
  }
}

/// MVVM View powered by [CounterCubit] demonstrating direct method calls.
class CounterCubitView extends StatelessWidget {
  /// Creates a [CounterCubitView].
  const CounterCubitView({super.key});

  static const List<int> _stepOptions = [1, 5, 10];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<CounterCubit, CounterState>(
      builder: (context, state) {
        final cubit = context.read<CounterCubit>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Cubit Pattern (Method -> State)',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${state.count}',
                      style: textTheme.displayLarge?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Current step: ${state.step}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FilledButton.tonalIcon(
                          onPressed: cubit.decrement,
                          icon: const Icon(Icons.remove),
                          label: Text('-${state.step}'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          onPressed: cubit.increment,
                          icon: const Icon(Icons.add),
                          label: Text('+${state.step}'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: cubit.reset,
                          child: const Text('Reset'),
                        ),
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
                    Text('Step Size', style: textTheme.titleSmall),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final option in _stepOptions)
                          ChoiceChip(
                            label: Text('+$option / -$option'),
                            selected: state.step == option,
                            onSelected: (_) => cubit.setStep(option),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Recent History', style: textTheme.titleSmall),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final value in state.history)
                          Chip(label: Text('$value')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
