import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/url_launcher_cubit.dart';
import '../cubit/url_launcher_state.dart';

class _LaunchPreset {
  const _LaunchPreset({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.uriString,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String uriString;
}

/// Screen demonstrating `url_launcher` for Email (`demo@gmail.com`), Phone, SMS, and Browser/App links.
@RoutePage()
class UrlLauncherPage extends StatefulWidget {
  /// Creates a [UrlLauncherPage].
  const UrlLauncherPage({super.key});

  @override
  State<UrlLauncherPage> createState() => _UrlLauncherPageState();
}

class _UrlLauncherPageState extends State<UrlLauncherPage> {
  final TextEditingController _customUrlController = TextEditingController();

  static const List<_LaunchPreset> _presets = [
    _LaunchPreset(
      title: 'Send Email',
      subtitle: 'demo@gmail.com',
      icon: Icons.email_outlined,
      uriString:
          'mailto:demo@gmail.com?subject=Flutter%20Package%20Demo&body=Hello!',
    ),
    _LaunchPreset(
      title: 'Open Browser (Flutter)',
      subtitle: 'https://flutter.dev',
      icon: Icons.public_outlined,
      uriString: 'https://flutter.dev',
    ),
    _LaunchPreset(
      title: 'Call Phone',
      subtitle: '+1 234 567 8900',
      icon: Icons.call_outlined,
      uriString: 'tel:+12345678900',
    ),
    _LaunchPreset(
      title: 'Send SMS',
      subtitle: '+1 234 567 8900',
      icon: Icons.sms_outlined,
      uriString: 'sms:+12345678900?body=Hello%20from%20Flutter!',
    ),
    _LaunchPreset(
      title: 'Open Maps App',
      subtitle: 'Search Flutter on Google Maps',
      icon: Icons.map_outlined,
      uriString: 'https://maps.google.com/?q=Flutter',
    ),
  ];

  @override
  void dispose() {
    _customUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('URL Launcher & Apps')),
      body: BlocBuilder<UrlLauncherCubit, UrlLauncherState>(
        builder: (context, state) {
          final cubit = context.read<UrlLauncherCubit>();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    state.statusMessage,
                    style: Theme.of(context).textTheme.titleSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _customUrlController,
                      keyboardType: TextInputType.url,
                      textInputAction: TextInputAction.go,
                      onSubmitted: cubit.openCustomInput,
                      decoration: const InputDecoration(
                        filled: true,
                        hintText: 'Enter link (e.g. pub.dev)',
                        prefixIcon: Icon(Icons.link),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: state.isLaunching
                        ? null
                        : () =>
                              cubit.openCustomInput(_customUrlController.text),
                    child: const Text('Open'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < _presets.length; i++) ...[
                if (i > 0) const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    leading: Icon(_presets[i].icon),
                    title: Text(_presets[i].title),
                    subtitle: Text(_presets[i].subtitle),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: state.isLaunching
                        ? null
                        : () => cubit.openUri(
                            Uri.parse(_presets[i].uriString),
                            label: _presets[i].title,
                          ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
