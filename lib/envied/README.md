# envied (Environment Variables & Obfuscated Secrets Guide)

Guide for managing `.env` secrets safely in Flutter using [`envied`](https://pub.dev/packages/envied) and `envied_generator` (documentation only — no Dart code added to the app).

---

## 1. Install Packages

```bash
flutter pub add envied
flutter pub add --dev envied_generator build_runner
```

---

## 2. Create `.env` and `.env.example`

Create `.env` at the project root (never commit this file):

```env
BASE_URL=https://api.example.com
API_KEY=your_secret_api_key_here
ENABLE_LOGS=true
```

Create `.env.example` (safe to commit as a template for other developers):

```env
BASE_URL=https://api.example.com
API_KEY=
ENABLE_LOGS=false
```

---

## 3. Ignore Private Files in `.gitignore`

Ensure `.env`, `.env.*` (except `!.env.example`), and generated env files are ignored:

```gitignore
.env
.env.*
!.env.example
**/env.g.dart
```

---

## 4. Define the `Env` Class

Create `lib/env/env.dart`:

```dart
import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env', obfuscate: true)
abstract final class Env {
  @EnviedField(varName: 'BASE_URL')
  static final String baseUrl = _Env.baseUrl;

  @EnviedField(varName: 'API_KEY', obfuscate: true)
  static final String apiKey = _Env.apiKey;

  @EnviedField(varName: 'ENABLE_LOGS', defaultValue: false)
  static final bool enableLogs = _Env.enableLogs;
}
```

### Useful `@EnviedField` Options
- `obfuscate: true`: XOR-obfuscates strings in the compiled binary instead of storing plain text.
- `defaultValue`: Fallback value if the key is missing from `.env`.
- `useConstant: true`: Generates `const` values (when `obfuscate` is `false`).

---

## 5. Generate `env.g.dart`

Run `build_runner` whenever `.env` or `env.dart` changes:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 6. Use Anywhere in Your App

```dart
import 'env/env.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: Env.baseUrl,
    headers: {'Authorization': 'Bearer ${Env.apiKey}'},
  ),
);
```

## Notes for Multiple Environments (`dev` / `prod`)

You can define separate classes pointing to `.env.dev` and `.env.prod`:

```dart
@Envied(path: '.env.dev', obfuscate: true)
abstract final class DevEnv { ... }

@Envied(path: '.env.prod', obfuscate: true)
abstract final class ProdEnv { ... }
```
