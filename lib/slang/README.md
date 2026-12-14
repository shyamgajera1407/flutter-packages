# slang (English / Gujarati / Hindi Localization)

Type-safe multi-language translation demo using `slang` and `slang_flutter` with 3 language buttons (`English`, `ગુજરાતી`, `हिन्दी`).

## Folder Layout

```text
slang/
├── README.md
├── slang.dart                       # Barrel export for lib/slang/
├── i18n/
│   ├── en.i18n.json                 # English (base locale)
│   ├── gu.i18n.json                 # Gujarati
│   └── hi.i18n.json                 # Hindi
├── generated/
│   └── strings.g.dart               # Generated via `dart run slang`
└── view/
    └── slang_page.dart              # Displays translated texts + 3 language buttons
```

## Regenerate Translations

```bash
dart run slang
```
