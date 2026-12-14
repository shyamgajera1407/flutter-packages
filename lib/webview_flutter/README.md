# webview_flutter (In-App Search & Browser)

Provides an in-app browser using `webview_flutter` and `WebViewCubit` so users can enter any website URL or search query in a search field and open it inside the app.

## Folder Layout

```text
webview_flutter/
├── README.md
├── webview_flutter.dart             # Barrel export for webview_flutter/
├── cubit/
│   ├── webview_cubit.dart           # URL normalization, progress & navigation state
│   └── webview_state.dart           # Immutable Equatable WebView state
└── view/
    └── webview_page.dart            # Search/URL bar + WebViewWidget + navigation controls
```

## URL Normalization

- `https://flutter.dev` -> opens `https://flutter.dev`
- `pub.dev` -> automatically adds `https://pub.dev`
- `flutter bloc` -> opens `https://www.google.com/search?q=flutter+bloc`
