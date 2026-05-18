# Second Rise

![coverage][coverage_badge]
[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

A cross-platform Flutter app for tracking tinker and maker sessions — log what you built, when you did it, and how it went.

Sessions are structured around **stages**, and each stage can have **segments**: timed intervals, measurements, or freeform notes. The goal is a lightweight logbook for iterative work, whether you're brewing, building, or experimenting.

---

## Architecture

The project follows **Clean Architecture** with three clear layers:

```
lib/
├── domain/          # Entities and enums (Session, Stage, SegmentType)
├── data/            # Drift database, repositories, type converters
│   ├── local/       # Database schema and generated code
│   ├── models/      # Aggregate query models (SegmentWithDetails)
│   └── repositories/
├── features/        # UI + Bloc per feature
│   ├── dashboard/   # Sessions list with DashboardBloc
│   └── session/     # Session detail, stages, segment forms
├── router/          # GoRouter route definitions
└── theme/           # App-wide spacing and theme
```

State is managed with **Bloc** throughout. Data is persisted locally via **Drift** (SQLite ORM with compile-time safety). Models use **Freezed** for immutability and union types.

---

## Tech Stack

| Concern | Library |
|---------|---------|
| UI framework | Flutter 3.41+ |
| State management | flutter_bloc / Bloc |
| Local persistence | Drift (SQLite) |
| Navigation | GoRouter |
| Immutable models | Freezed |
| Localisation | flutter_localizations + ARB |
| Linting | very_good_analysis + bloc_lint |

---

## Flavors

The app ships with three build flavors:

```sh
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart
```

Supported platforms: **iOS, Android, Web, Windows**.

---

## Getting Started

```sh
# Install Flutter 3.41+ (or use FVM — .fvmrc is included)
fvm use

# Get dependencies
flutter pub get

# Run code generation (Drift + Freezed)
dart run build_runner build --delete-conflicting-outputs

# Run on your device/emulator
flutter run --flavor development --target lib/main_development.dart
```

---

## Tests

```sh
# Run all unit and widget tests
very_good test --coverage --test-randomize-ordering-seed random

# View coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/ && open coverage/index.html
```

---

## Linting

```sh
# Bloc lint
dart run bloc_tools:bloc lint .
```

Bloc linting is also available via the [VSCode bloc extension][bloc_extension_link].

---

## Localisation

Translations live in `lib/l10n/arb/`. To add a new string:

1. Add it to `app_en.arb`
2. Run `flutter gen-l10n --arb-dir="lib/l10n/arb"` (or just `flutter run`)
3. Access via `context.l10n.yourKey`

---

[coverage_badge]: coverage_badge.svg
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
[bloc_extension_link]: https://marketplace.visualstudio.com/items?itemName=FelixAngelov.bloc
