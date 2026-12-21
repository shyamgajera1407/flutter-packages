import 'package:auto_route/auto_route.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:material_ui/material_ui.dart';

class _SpinKitDemo {
  const _SpinKitDemo({
    required this.name,
    required this.color,
    required this.builder,
  });

  final String name;
  final Color color;
  final Widget Function(Color color) builder;
}

/// Showcases 5 loading animations from `flutter_spinkit` in different colors.
@RoutePage()
class SpinKitPage extends StatelessWidget {
  /// Creates a [SpinKitPage].
  const SpinKitPage({super.key});

  static final List<_SpinKitDemo> _loaders = [
    _SpinKitDemo(
      name: 'SpinKitWave',
      color: Colors.indigo,
      builder: (color) => SpinKitWave(color: color, size: 40),
    ),
    _SpinKitDemo(
      name: 'SpinKitFadingCircle',
      color: Colors.teal,
      builder: (color) => SpinKitFadingCircle(color: color, size: 44),
    ),
    _SpinKitDemo(
      name: 'SpinKitPulse',
      color: Colors.deepOrange,
      builder: (color) => SpinKitPulse(color: color, size: 44),
    ),
    _SpinKitDemo(
      name: 'SpinKitThreeBounce',
      color: Colors.purple,
      builder: (color) => SpinKitThreeBounce(color: color, size: 32),
    ),
    _SpinKitDemo(
      name: 'SpinKitDoubleBounce',
      color: Colors.green,
      builder: (color) => SpinKitDoubleBounce(color: color, size: 44),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('flutter_spinkit Loaders')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _loaders.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final loader = _loaders[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  SizedBox(
                    width: 56,
                    height: 56,
                    child: Center(child: loader.builder(loader.color)),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      loader.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
