# Blog App

Flutter client for a blog backend, developed in the **Mobile Computing** module at HFTM.

> **Status:** The app is currently a UI prototype. Posts come from static sample data
> (`lib/data/sample_blogs.dart`); creating, editing and deleting are not persisted yet.
> The data structure already matches the `GET /entries` endpoint of the blog backend.

## Features

- **Blog list** with title, preview, author, date, likes and comment count
- **Detail view** with previous/next navigation between posts, plus edit and delete (with confirmation dialog)
- **Editor** for creating and editing posts with form validation
- **Settings:** theme (system / light / dark) and language (no effect yet)
- **Responsive layout:** `NavigationBar` at the bottom on narrow screens, `NavigationRail` on the side from 600 px width
- **Deep links** via `go_router`, e.g. `/blog/2` or `/blog/2/edit`

## Requirements

- Flutter SDK with Dart `^3.14.0`

## Getting Started

```bash
flutter pub get
flutter run
```

Run tests:

```bash
flutter test
```

Regenerate app icons (after changing `assets/icon/`):

```bash
dart run flutter_launcher_icons
```

## Project Structure

```
lib/
├── main.dart               # Entry point, MaterialApp.router, theme mode
├── data/sample_blogs.dart  # Static sample data (placeholder for the backend)
├── models/blog.dart        # Blog model incl. fromJson
├── router/
│   ├── app_routes.dart     # Path constants and helpers
│   └── app_router.dart     # GoRouter configuration, ScaffoldWithNavBar
├── screens/
│   ├── home.dart           # Blog list
│   ├── blog_detail.dart    # Detail view
│   ├── blog_editor.dart    # Create / edit
│   └── settings.dart       # Settings
└── theme/
    ├── app_theme.dart      # Light and dark theme (font: Inter)
    └── theme_mode_scope.dart # Provides the selected ThemeMode in the widget tree
test/                       # Widget and unit tests (model, navigation, theme)
docs/CLASSES.md             # Overview of the widgets and classes used
```

## Navigation

| Path             | Page          | Tab           |
|------------------|---------------|---------------|
| `/`              | Blog list     | Blogs         |
| `/blog/:id`      | Detail view   | Blogs         |
| `/blog/:id/edit` | Edit post     | Blogs         |
| `/create`        | New post      | Neuer Beitrag |
| `/settings`      | Settings      | Einstellungen |

The tabs are implemented as a `StatefulShellRoute` and keep their state. Unknown IDs redirect
back to the list.

## Dependencies

| Package                   | Purpose                          |
|---------------------------|----------------------------------|
| `go_router`               | Declarative routing              |
| `material_ui`             | Material widgets                 |
| `flutter_lints`           | Lint rules (dev)                 |
| `flutter_launcher_icons`  | App icon generation (dev)        |

## Documentation

An overview of all widgets and classes used, with short explanations, can be found in
[`docs/CLASSES.md`](docs/CLASSES.md) (German).
