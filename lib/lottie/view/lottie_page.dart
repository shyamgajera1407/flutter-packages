import 'package:auto_route/auto_route.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a local Lottie JSON animation with Play/Pause, Repeat & Speed controls.
@RoutePage()
class LottiePage extends StatefulWidget {
  /// Creates a [LottiePage].
  const LottiePage({super.key});

  @override
  State<LottiePage> createState() => _LottiePageState();
}

class _LottiePageState extends State<LottiePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isPlaying = true;
  bool _repeat = true;
  double _speed = 1.0;
  Duration _baseDuration = const Duration(seconds: 2);

  static const List<double> _speedOptions = [0.5, 1.0, 2.0];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _baseDuration);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyPlayback() {
    final scaledMs = (_baseDuration.inMilliseconds / _speed).round().clamp(
      100,
      60000,
    );
    _controller.duration = Duration(milliseconds: scaledMs);
    if (!_isPlaying) {
      _controller.stop();
    } else if (_repeat) {
      _controller.repeat();
    } else {
      _controller.forward(from: _controller.value == 1 ? 0 : _controller.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie Animation')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Lottie.asset(
                  'assets/animations/demo_animation.json',
                  controller: _controller,
                  width: 200,
                  height: 200,
                  onLoaded: (composition) {
                    _baseDuration = composition.duration;
                    _applyPlayback();
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    setState(() => _isPlaying = !_isPlaying);
                    _applyPlayback();
                  },
                  icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  label: Text(_isPlaying ? 'Pause' : 'Play'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    _controller.reset();
                    setState(() => _isPlaying = true);
                    _applyPlayback();
                  },
                  icon: const Icon(Icons.replay),
                  label: const Text('Restart'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Loop Animation'),
                  value: _repeat,
                  onChanged: (value) {
                    setState(() => _repeat = value);
                    _applyPlayback();
                  },
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Text('Speed'),
                      const Spacer(),
                      Wrap(
                        spacing: 8,
                        children: [
                          for (final option in _speedOptions)
                            ChoiceChip(
                              label: Text('${option}x'),
                              selected: _speed == option,
                              onSelected: (_) {
                                setState(() => _speed = option);
                                _applyPlayback();
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
