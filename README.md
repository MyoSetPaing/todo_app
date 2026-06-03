# Flutter Todo App

## Project Overview

This is a Flutter TODO application built for a coding assignment. It implements the main TODO workflow using Clean Architecture, BLoC state management, encrypted local storage, English/Myanmar localization, theme switching, responsive/adaptive UI utilities, reusable UI widgets, and automated tests.

The app is intentionally focused: it provides a complete local TODO experience without adding extra product features that were not required.

## Requirements Covered

- [x] Local Storage
- [x] BLoC State Management
- [x] Clean Architecture
- [x] Localization English/Myanmar
- [x] Data Encryption
- [x] Unit Testing
- [x] UI / Widget Testing

## Features

- Add Todo
- Edit Todo
- Delete Todo
- Mark completed / pending
- Light / Dark / System theme switching
- English / Myanmar language switching
- Encrypted local persistence

## Screenshots

### Home Screen

| Android Home | Dark Theme Home |
| --- | --- |
| <img src="docs/screenshots/todos_lis_home_android.png" alt="Android home screen showing the todo list" width="300"> | <img src="docs/screenshots/todo_list_home_dark_theme.png" alt="Todo list home screen in dark theme" width="300"> |
| Main TODO list on Android. | Main TODO list with dark mode enabled. |

### Theme Support

| Light Mode Flow | Dark Mode Flow |
| --- | --- |
| <img src="docs/screenshots/add_todo_list_light.png" alt="Add todo flow in light theme" width="300"> | <img src="docs/screenshots/add_to_do_list_dark_mm.png" alt="Add todo flow in dark theme" width="300"> |
| Add Todo form in light theme. | Add Todo form in dark theme. |

### Localization

| English | Myanmar |
| --- | --- |
| <img src="docs/screenshots/adaptive_alert_dialog_ios_eng.png" alt="English localized delete confirmation dialog" width="300"> | <img src="docs/screenshots/todo_list_home_ios_dark_theme_mm.png" alt="Myanmar localized todo home screen" width="300"> |
| English localized confirmation dialog. | Myanmar localized home screen. |

### Adaptive Dialogs

| Android Dialog | iOS Dialog |
| --- | --- |
| <img src="docs/screenshots/adaptive_alert_dialog_android.png" alt="Material adaptive alert dialog on Android" width="300"> | <img src="docs/screenshots/adaptive_alert_dialog_ios.png" alt="Cupertino adaptive alert dialog on iOS" width="300"> |
| Material-style delete confirmation. | Cupertino-style delete confirmation. |

### Add Todo Flow

| Light Theme | Dark Theme / Myanmar |
| --- | --- |
| <img src="docs/screenshots/add_todo_list_light.png" alt="Add todo screen in light theme" width="300"> | <img src="docs/screenshots/add_to_do_list_dark_mm.png" alt="Add todo screen in dark theme with Myanmar localization" width="300"> |
| Creating a todo in light mode. | Creating a todo in dark mode with Myanmar localization. |

## How to Run

Run the setup script first:

```bash
bash scripts/setup.sh
```

Start the app:

```bash
bash scripts/run.sh
```

## Quality Commands

Run formatting check, analyzer, and tests:

```bash
bash scripts/check.sh
```

Run tests only:

```bash
bash scripts/test.sh
```

Run tests with coverage:

```bash
bash scripts/coverage.sh
```

The coverage script prints the line coverage percentage in the terminal.

The coverage report is written to:

```text
coverage/lcov.info
```

If `genhtml` is installed, the coverage script also generates:

```text
coverage/html/index.html
```

## Build APK

Build a release APK with obfuscation and split debug info:

```bash
bash scripts/build_apk.sh
```

## App Startup Flow

```text
main()
  ↓
WidgetsFlutterBinding.ensureInitialized()
  ↓
Hive.initFlutter()
  ↓
configureDependencies()
  ↓
LocaleCubit loads saved language
  ↓
ThemeCubit loads saved theme
  ↓
TodoBloc dispatches TodosStarted
  ↓
Todos load from encrypted Hive storage
```

## Architecture

```text
Presentation
  ↓
BLoC
  ↓
Domain Repository Contract
  ↓
Data Repository Implementation
  ↓
Local Data Source
  ↓
Encrypted Hive Storage
```

### Presentation

The presentation layer contains pages, reusable feature widgets, and BLoC classes. UI widgets do not access Hive directly. User actions are converted into BLoC events.

### Domain

The domain layer contains the immutable `Todo` entity and repository contract. It does not depend on Hive, Flutter UI, or data models.

### Data

The data layer contains `TodoModel`, the local data source, and repository implementation. It converts between domain entities and stored JSON maps.

### Core

The core layer contains reusable app-wide utilities such as dependency injection, encrypted Hive storage, responsive helpers, adaptive widgets, theme tokens, and base UI widgets.

### App

The app layer contains app-level concerns such as localization extensions, locale state, theme state, and app theme definitions.

## Folder Structure

```text
lib/app
lib/core
lib/features/todos/data
lib/features/todos/domain
lib/features/todos/presentation
test/app
test/features
test/helpers
scripts
```

### Key folders

- `lib/app`: app-level localization and theme state
- `lib/core`: shared infrastructure, widgets, responsive/adaptive utilities, storage, dependency injection
- `lib/features/todos/data`: Hive data source, model, repository implementation
- `lib/features/todos/domain`: Todo entity and repository contract
- `lib/features/todos/presentation`: Todo BLoC, page, and widgets
- `test/app`: ThemeCubit and LocaleCubit tests
- `test/features`: Todo BLoC, repository, page, and widget tests
- `test/helpers`: test app wrapper, fake repository, test storage helpers
- `scripts`: setup, run, check, test, coverage, clean, and build scripts

## State Management

### TodoBloc

`TodoBloc` manages TODO loading and mutations. It receives UI events and calls only the domain repository contract.

Supported events:

- `TodosStarted`
- `TodoAdded`
- `TodoUpdated`
- `TodoDeleted`
- `TodoCompletionToggled`

### ThemeCubit

`ThemeCubit` manages the selected theme mode:

- System
- Light
- Dark

The selected theme mode is persisted locally.

### LocaleCubit

`LocaleCubit` manages the selected app language:

- English
- Myanmar

The selected locale is persisted locally.

### Add Todo Flow

```text
User taps Save
  ↓
TodoAdded event
  ↓
TodoBloc
  ↓
TodoRepository
  ↓
TodoLocalDataSource
  ↓
Encrypted Hive Box
  ↓
UI rebuilds
```

## Encrypted Local Storage

Todo data is stored in an encrypted Hive box.

The app uses:

- `HiveAesCipher` for Hive box encryption
- `Hive.generateSecureKey()` to generate the encryption key
- `flutter_secure_storage` to store the generated key securely

The encryption key is generated once and is not hardcoded in source code.

### Encryption Key Flow

First launch:

```text
No key found
  ↓
Generate key
  ↓
Store key securely
  ↓
Open encrypted box
```

Next launch:

```text
Read key
  ↓
Open encrypted box
  ↓
Load todos
```

## Localization

Localization is implemented with Flutter-generated localizations from ARB files:

- `lib/l10n/app_en.arb`
- `lib/l10n/app_my.arb`

UI text is accessed through:

```dart
context.l10n
```

`LocaleCubit` stores the selected language in local settings so the app can restore it on the next launch.

## Theme

The app supports:

- Light mode
- Dark mode
- System mode

Theme state is managed by `ThemeCubit` and applied through `MaterialApp.themeMode`.

`AppTheme` defines the light and dark theme configuration. The selected theme is visible in the app bar selector.

## Responsive and Adaptive UI

Responsive layout helpers are provided through `ResponsiveValues`, including page padding and content width.

Adaptive UI widgets include:

- `AdaptiveAlertDialog`
- `AdaptiveLoadingIndicator`

These widgets choose Cupertino or Material presentation depending on the platform.

## Reusable Widgets

The app includes a small reusable UI foundation:

- `AppText`
- `AppButton`
- `AppTextField`
- `AppCard`

These widgets keep styling consistent without creating unnecessary abstractions.

## Testing

The project includes both unit tests and widget tests.

Test coverage includes:

- Todo repository behavior
- Todo BLoC events and state changes
- ThemeCubit persistence
- LocaleCubit persistence
- Todo list UI
- Todo item UI
- Todo form UI
- Empty state UI
- App bar theme/language selector UI

Widget tests use a fake repository where appropriate so UI behavior can be tested without relying on real persistence.

The test structure mirrors the app structure:

```text
test/app
test/features
test/helpers
```

## Design Decisions

### Why BLoC

BLoC provides predictable event-to-state flow and makes the TODO business flow easy to test. It also keeps UI widgets free from persistence logic.

### Why Hive

Hive is lightweight, fast, and suitable for local-first Flutter apps. It works well for storing a small TODO list without requiring a remote backend.

### Why encrypted storage

The assignment requires secure local persistence. Hive encrypts the stored TODO data, while `flutter_secure_storage` protects the encryption key.

### Why no UseCase layer

The app has a small feature set and simple repository operations. Adding use cases would add boilerplate without meaningful separation at this size. The architecture still keeps clear boundaries between presentation, domain contracts, and data implementation.

### Why scripts

Scripts make review and submission easier. They provide consistent commands for setup, checking, testing, coverage, and APK building.


## Submission Notes

Before review, run:

```bash
bash scripts/check.sh
```

To run tests only:

```bash
bash scripts/test.sh
```
