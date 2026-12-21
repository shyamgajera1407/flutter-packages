import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../cubit/webview_cubit.dart';
import '../cubit/webview_state.dart';

/// In-app browser page with a URL/search field backed by [WebViewCubit].
@RoutePage()
class WebViewPage extends StatefulWidget {
  /// Creates a [WebViewPage].
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final TextEditingController _urlController;
  WebViewController? _webViewController;

  @override
  void initState() {
    super.initState();
    final initialUrl = context.read<WebViewCubit>().state.url;
    _urlController = TextEditingController(text: initialUrl);
    _initController(initialUrl);
  }

  void _initController(String initialUrl) {
    try {
      final controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (url) {
              if (!mounted) return;
              _urlController.text = url;
              context.read<WebViewCubit>().onPageStarted(url);
            },
            onProgress: (progress) {
              if (!mounted) return;
              context.read<WebViewCubit>().updateProgress(progress);
            },
            onPageFinished: (url) async {
              if (!mounted) return;
              final canGoBack = await _webViewController?.canGoBack() ?? false;
              final canGoForward =
                  await _webViewController?.canGoForward() ?? false;
              if (!mounted) return;
              _urlController.text = url;
              context.read<WebViewCubit>().onPageFinished(
                url: url,
                canGoBack: canGoBack,
                canGoForward: canGoForward,
              );
            },
            onWebResourceError: (error) {
              if (!mounted) return;
              context.read<WebViewCubit>().setError(error.description);
            },
          ),
        )
        ..loadRequest(Uri.parse(initialUrl));
      _webViewController = controller;
    } catch (_) {
      // Platform implementation may be unavailable in headless widget tests.
      _webViewController = null;
    }
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  static const List<({String label, String url})> _quickSites = [
    (label: 'pub.dev', url: 'https://pub.dev'),
    (label: 'Flutter Docs', url: 'https://docs.flutter.dev'),
    (label: 'Dart Docs', url: 'https://dart.dev/guides'),
  ];

  Future<void> _openUrl(String input) async {
    final normalized = context.read<WebViewCubit>().submitUrl(input);
    if (normalized == null) return;
    _urlController.text = normalized;
    FocusScope.of(context).unfocus();
    await _webViewController?.loadRequest(Uri.parse(normalized));
  }

  Future<void> _loadSubmittedInput() => _openUrl(_urlController.text);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WebViewCubit, WebViewState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage &&
          current.errorMessage != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.errorMessage!)),
        );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('WebView Browser'),
            actions: [
              IconButton(
                tooltip: 'Back',
                icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                onPressed: state.canGoBack
                    ? () => _webViewController?.goBack()
                    : null,
              ),
              IconButton(
                tooltip: 'Forward',
                icon: const Icon(Icons.arrow_forward_ios, size: 18),
                onPressed: state.canGoForward
                    ? () => _webViewController?.goForward()
                    : null,
              ),
              IconButton(
                tooltip: 'Reload',
                icon: const Icon(Icons.refresh),
                onPressed: () => _webViewController?.reload(),
              ),
            ],
            bottom: state.isLoading
                ? PreferredSize(
                    preferredSize: const Size.fromHeight(3),
                    child: LinearProgressIndicator(
                      value: state.progress > 0 ? state.progress / 100 : null,
                    ),
                  )
                : null,
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _urlController,
                        keyboardType: TextInputType.url,
                        textInputAction: TextInputAction.go,
                        onSubmitted: (_) => _loadSubmittedInput(),
                        decoration: InputDecoration(
                          filled: true,
                          hintText: 'Enter site URL or search...',
                          prefixIcon: const Icon(Icons.search),
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          suffixIcon: IconButton(
                            tooltip: 'Clear',
                            icon: const Icon(Icons.clear),
                            onPressed: _urlController.clear,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: _loadSubmittedInput,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Go'),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      for (var i = 0; i < _quickSites.length; i++) ...[
                        if (i > 0) const SizedBox(width: 8),
                        ActionChip(
                          avatar: const Icon(Icons.public, size: 16),
                          label: Text(_quickSites[i].label),
                          onPressed: () => _openUrl(_quickSites[i].url),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: _webViewController != null
                    ? WebViewWidget(controller: _webViewController!)
                    : Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'WebView ready for: ${state.url}',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
