## Personal Khata Book (Offline) — Flutter App

This repository is **ONLY** for a **personal khata book** mobile app (Android-first).  
It is **not** a CRM and does not connect to the internet.

### What you get in this first step

- **Flutter-ready project structure** (clean `lib/` architecture)
- **Offline-first** design (local SQLite via `sqflite`)
- **Fast UI** foundations (simple state + minimal rebuilds)
- A **step-by-step explanation** of each important file/folder

> Note: Flutter SDK is not installed in this workspace environment, so platform folders like `android/` are **not auto-generated here**.  
> On your machine (with Flutter installed), you can generate them safely using:
>
> ```bash
> flutter create .
> flutter pub get
> ```
>
> This will create `android/`, `ios/`, etc. while keeping our `lib/` code.

---

### Folder structure (created in this step)

```
.
├─ pubspec.yaml
├─ analysis_options.yaml
├─ .gitignore
└─ lib/
   ├─ main.dart
   ├─ app.dart
   ├─ core/
   │  ├─ theme/
   │  │  └─ app_theme.dart
   │  └─ types/
   │     └─ enums.dart
   ├─ data/
   │  └─ local/
   │     └─ app_database.dart
   ├─ features/
   │  ├─ dashboard/
   │  │  └─ dashboard_screen.dart
   │  └─ transactions/
   │     ├─ add_transaction_screen.dart
   │     ├─ transaction_model.dart
   │     └─ transaction_repository.dart
   └─ widgets/
      └─ money_chip.dart
```

---

### Step-by-step: what each file does

- **`pubspec.yaml`**
  - Defines the Flutter package name and dependencies.
  - Includes `sqflite` + `path` for SQLite storage (100% offline).

- **`analysis_options.yaml`**
  - Enables recommended lint rules for consistent, safe code.

- **`.gitignore`**
  - Prevents build outputs and local tool state from being committed.

- **`lib/main.dart`**
  - App entry point. Calls `runApp(...)`.

- **`lib/app.dart`**
  - `MaterialApp` setup (theme, routes) and the first screen.

- **`lib/core/theme/app_theme.dart`**
  - Central place for a simple, clean theme (colors, typography).

- **`lib/core/types/enums.dart`**
  - App enums: money in/out, payment modes, expense categories.

- **`lib/data/local/app_database.dart`**
  - SQLite initialization + schema.
  - Creates the `transactions` table.

- **`lib/features/transactions/transaction_model.dart`**
  - The single source of truth model for a transaction row.

- **`lib/features/transactions/transaction_repository.dart`**
  - Small data-access layer for inserting/listing/summaries.

- **`lib/features/dashboard/dashboard_screen.dart`**
  - Dashboard UI:
    - total balance
    - category-wise expense totals

- **`lib/features/transactions/add_transaction_screen.dart`**
  - Manual entry screen for money IN / money OUT.

- **`lib/widgets/money_chip.dart`**
  - Small reusable UI component for showing money values cleanly.

---

### Next steps (after this commit)

- Implement the transaction list screen (history)
- Wire dashboard to real SQLite queries (totals + category summary)
- Polish UI (spacing, typography, empty states)