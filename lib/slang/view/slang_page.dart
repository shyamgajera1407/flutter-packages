import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import '../generated/strings.g.dart';

/// Demonstrates `slang` translations across English, Gujarati, and Hindi.
@RoutePage()
class SlangPage extends StatelessWidget {
  /// Creates a [SlangPage].
  const SlangPage({super.key});

  static const List<({String label, AppLocale locale})> _languageOptions = [
    (label: 'English', locale: AppLocale.en),
    (label: 'ગુજરાતી', locale: AppLocale.gu),
    (label: 'हिन्दी', locale: AppLocale.hi),
  ];

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final activeLocale = LocaleSettings.currentLocale;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(t.pageTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.greeting, style: textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(t.subtitle, style: textTheme.titleMedium),
                    const SizedBox(height: 12),
                    Text(t.description, style: textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                for (var i = 0; i < _languageOptions.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: activeLocale == _languageOptions[i].locale
                        ? FilledButton(
                            onPressed: () => LocaleSettings.setLocale(
                              _languageOptions[i].locale,
                            ),
                            child: Text(_languageOptions[i].label),
                          )
                        : OutlinedButton(
                            onPressed: () => LocaleSettings.setLocale(
                              _languageOptions[i].locale,
                            ),
                            child: Text(_languageOptions[i].label),
                          ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
