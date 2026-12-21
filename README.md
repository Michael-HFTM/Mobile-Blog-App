# Blog App

Flutter client for a blog backend, developed in the **Mobile Computing** module at HFTM.

> **Status:** Posts are kept in memory, starting with sample data
> (`lib/data/sample_blogs.dart`); they are not connected to the backend yet.
> The data structure already matches the `GET /entries` endpoint of the blog backend.

## Features

- **Blog list** with title, preview, author, date, likes and comment count
- **Detail view** with previous/next navigation between posts, plus edit and delete (with confirmation dialog)
- **Editor** for creating and editing posts with form validation
- **Settings:** theme (system / light / dark) and language (system / German / English), both saved on the device
- **Internationalization:** German and English, texts in ARB files, dates and numbers formatted per language
- **Responsive layout:** `NavigationBar` at the bottom on narrow screens, `NavigationRail` on the side from 600 px width
- **Deep links** via `go_router`, e.g. `/blog/2` or `/blog/2/edit`

## Requirements

- Flutter SDK with Dart `^3.14.0`

## Getting Started

```bash
flutter pub get
flutter run
```

Run tests (with coverage report in `coverage/lcov.info`):

```bash
flutter test --coverage
```

Run the integration test (create → list → delete) on an Android emulator or device:

```bash
flutter test integration_test
```

On Windows, building with plugins needs symlink support: enable Developer Mode
(`start ms-settings:developers`).

Texts live in `lib/l10n/app_en.arb` (template) and `lib/l10n/app_de.arb`. After changing them,
`flutter gen-l10n` regenerates `AppLocalizations` (also done by `flutter run`).

Regenerate app icons (after changing `assets/icon/`):

```bash
dart run flutter_launcher_icons
```

## Project Structure

```
lib/
├── main.dart               # Entry point, providers, MaterialApp.router
├── data/
│   ├── blog_repository.dart          # Access point for blog data
│   ├── blog_data_source.dart         # Interface for data sources
│   ├── in_memory_blog_data_source.dart # Keeps blogs in memory
│   └── sample_blogs.dart             # Sample data
├── l10n/                   # ARB files and generated AppLocalizations
├── models/blog.dart        # Blog model incl. fromJson
├── providers/blog_provider.dart # State of the blog list
├── router/
│   ├── app_routes.dart     # Path constants and helpers
│   └── app_router.dart     # GoRouter configuration, ScaffoldWithNavBar
├── screens/
│   ├── home.dart           # Blog list
│   ├── blog_detail.dart    # Detail view
│   ├── blog_editor.dart    # Create / edit
│   └── settings.dart       # Settings
├── settings/app_settings.dart # Theme and language, saved on the device
└── theme/
    └── app_theme.dart      # Light and dark theme (font: Inter)
test/                       # Unit and widget tests, same folders as lib/
integration_test/           # End-to-end flow on a device or emulator
docs/CLASSES.md             # Overview of the widgets and classes used
```

## Navigation

| Path             | Page          | Tab           |
|------------------|---------------|---------------|
| `/`              | Blog list     | Blogs         |
| `/blog/:id`      | Detail view   | Blogs         |
| `/blog/:id/edit` | Edit post     | Blogs         |
| `/create`        | New post      | New post      |
| `/settings`      | Settings      | Settings      |

The tabs are implemented as a `StatefulShellRoute` and keep their state. Unknown IDs redirect
back to the list.

## Dependencies

| Package                   | Purpose                          |
|---------------------------|----------------------------------|
| `go_router`               | Declarative routing              |
| `material_ui`             | Material widgets                 |
| `provider`                | State management                 |
| `flutter_localizations`, `intl` | Translations, date and number formatting |
| `shared_preferences`      | Saves theme and language         |
| `flutter_lints`           | Lint rules (dev)                 |
| `mocktail`                | Mocks in unit tests (dev)        |
| `flutter_launcher_icons`  | App icon generation (dev)        |

## Documentation

An overview of all widgets and classes used, with short explanations, can be found in
[`docs/CLASSES.md`](docs/CLASSES.md) (German).

## CI

GitHub Actions (`.github/workflows/ci.yml`) runs on every push and pull request: format check,
`flutter analyze` and `flutter test --coverage`. The coverage summary appears in the job summary,
the full `lcov.info` is attached as an artifact.
