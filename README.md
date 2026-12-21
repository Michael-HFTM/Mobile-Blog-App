# Blog App

Flutter client for a blog backend, developed in the **Mobile Computing** module at HFTM.

> **Status:** The app starts with sample data kept in memory (reset on restart); the backend can be
> chosen in the settings. Reading from the backend works without login; creating,
> editing, deleting and liking need a Keycloak login, which is not built in yet (the backend answers
> with 401 and the app asks to log in).

## Features

- **Blog list** with title, preview, author, date, likes and comment count
- **Detail view** with previous/next navigation between posts, plus edit and delete (with confirmation dialog)
- **Editor** for creating and editing posts with form validation
- **Settings:** theme (system / light / dark), language (system / German / English) and data source
  (sample data / backend), all saved on the device
- **Internationalization:** German and English, texts in ARB files, dates and numbers formatted per language
- **Responsive layout:** `NavigationBar` at the bottom on narrow screens, `NavigationRail` on the side from 600 px width
- **Deep links** via `go_router`, e.g. `/blog/2` or `/blog/2/edit`

## Backend

The app uses the blog backend at
`https://d-cap-blog-backend---v2.whitepond-b96fee4b.westeurope.azurecontainerapps.io`
(Swagger UI under `/q/swagger-ui/`). Another backend can be set with:

```bash
flutter run --dart-define=BLOG_API_URL=http://10.0.2.2:8080
```

Tests never use the network: they run with the sample data in memory or a mocked HTTP client.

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
│   ├── blog_api_data_source.dart     # Data source for the blog backend
│   ├── blog_api_exception.dart       # Error status from the backend
│   ├── api_config.dart               # Backend URL
│   ├── in_memory_blog_data_source.dart # Keeps blogs in memory
│   └── sample_blogs.dart             # Sample data
├── l10n/                   # ARB files and generated AppLocalizations
├── models/
│   ├── blog.dart           # Post in the list (preview)
│   └── blog_entry.dart     # Full post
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
├── theme/
│   └── app_theme.dart      # Light and dark theme (font: Inter)
└── widgets/                # Shared widgets (loading the full post, error messages)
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
| `http`                    | Requests to the blog backend     |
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
