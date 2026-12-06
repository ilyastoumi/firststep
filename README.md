# FirstStep

FirstStep is my first Flutter application. It is an internship and application
management demo written in Dart and designed with Material 3.

The app allows a user to:

- Search internship offers by title, company, or description
- Filter offers by domain and city
- View offer details, requirements, deadlines, and skills
- Save offers as favorites
- Submit applications with a validated form
- Track application statuses and status history
- Switch between French and Arabic
- Switch between light and dark themes
- Keep favorites and applications after restarting the app

## Requirements

- Flutter SDK
- Dart SDK
- A configured device or emulator
- On Windows, Android Studio or Visual Studio Build Tools for Windows development

Check the local environment with:

```bash
flutter doctor
```

## Installation

Clone or download the project, open a terminal in the project folder, and run:

```bash
flutter pub get
```

## Run the app

List the available devices:

```bash
flutter devices
```

Start the app:

```bash
flutter run
```

To start on a specific device:

```bash
flutter run -d <device-id>
```

For example, run the Windows desktop version with:

```bash
flutter run -d windows
```

## Test

Run the widget test suite with:

```bash
flutter test
```

## Project structure

```text
lib/
├── main.dart                 # App startup and Hive initialization
├── core/
│   ├── app_state.dart        # Shared state, models, and business rules
│   ├── app_theme.dart        # Light and dark Material themes
│   └── mock_data.dart        # Sample offers and local database setup
└── feature/
    └── home/
        ├── views/            # Screens and pages
        └── widgets/          # Reusable offer and status widgets

assets/
└── IMAGE/                    # App images and logo

test/
└── widget_test.dart          # Basic widget test
```

## Technologies and packages

- [Flutter](https://docs.flutter.dev/)
- [Dart](https://dart.dev/)
- Material 3
- Hive CE for local persistence
- Flutter test for widget testing

## What I learned

Building this app helped me learn:

- How to create and organize a Flutter project
- How `StatelessWidget` and `StatefulWidget` differ
- How to build layouts with `Scaffold`, `Row`, `Column`, `ListView`, and `Wrap`
- How to navigate between pages with `Navigator`
- How to react to user input and update UI state
- How to validate forms and handle controllers
- How to create reusable widgets
- How to separate pages, shared state, models, and themes
- How to use `ValueNotifier` and `ListenableBuilder`
- How to change languages and text direction at runtime
- How to implement light and dark themes
- How to persist local data with Hive
- How to test a basic Flutter widget

## Example application rules

- An offer can be favorited or unfavorited once
- The same offer can only receive one active application
- Applications receive references in the format `FS-2026-0001`
- Closed or expired offers cannot accept applications
- Application statuses only move forward
- Every status change is stored in a history timeline

## Useful resources

- [Flutter documentation](https://docs.flutter.dev/)
- [Flutter first app tutorial](https://docs.flutter.dev/get-started/codelab)
- [Dart language overview](https://dart.dev/language)
- [Flutter widget catalog](https://docs.flutter.dev/ui/widgets)
