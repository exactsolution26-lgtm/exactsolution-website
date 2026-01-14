# Khata Book (Flutter, Offline-first)

Personal khata book app built with Flutter for **Android**, designed to work **fully offline** with a **local SQLite** database (no CRM, no internet dependency).

## What’s included

- **Offline-first**: all data stays on device
- **SQLite** using `sqflite`
- **Clean UI** using Material 3 + Google Fonts
- **Simple architecture**: DB → Repository → Riverpod State → UI

## Run locally

1. Install Flutter (stable) on your machine.
2. From this repo root:

```bash
flutter pub get
flutter run
```

If you cloned only the Dart project files and you don’t have platform folders yet, generate them once:

```bash
flutter create .
```

## Folder structure (high level)

```
lib/
  app.dart                       # MaterialApp + theme + home route
  main.dart                      # App entry point
  core/
    db/app_database.dart         # SQLite open/create + schema
    theme/app_theme.dart         # App theme (Material 3)
    utils/money.dart             # Money parsing/formatting helpers
  features/
    khata/
      data/                      # Repository implementations
      model/                     # Data models
      presentation/              # Screens/widgets
      state/                     # Riverpod providers/notifiers
```