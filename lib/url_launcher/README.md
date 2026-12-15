# url_launcher (Email, Phone, SMS & External App Links)

Opens external applications (`mailto:demo@gmail.com`, `tel:`, `sms:`, browser, and Maps) using `url_launcher` and `UrlLauncherCubit`.

## Folder Layout

```text
url_launcher/
├── README.md
├── url_launcher.dart                # Barrel export for lib/url_launcher/
├── cubit/
│   ├── url_launcher_cubit.dart      # openUri() & openCustomInput()
│   └── url_launcher_state.dart      # isLaunching, lastUri, statusMessage
└── view/
    └── url_launcher_page.dart       # @RoutePage() UI for email, phone, SMS, Maps & custom links
```
