# Blind Buy (Flutter, presentation layer)

Plain `Navigator` named routes, `setState` only, static mock data. No backend.

## Run

```bash
flutter create . --platforms=android,ios   # once, generates platform folders
flutter pub get
flutter run
```

## Structure

```
lib/
  main.dart, app.dart        entry + route table
  core/
    core.dart                one import for everything shared
    routes.dart              route names
    theme/                   colors, text styles, ThemeData
    data/                    models + mock data
    widgets/                 reusable widgets
  features/<name>/           one folder per feature, screens only
```

## Status

All screens from the Figma design are built (presentation layer, mock data).

Not done yet: real data/state (cart, auth, settings), a real map on Track Package,
light theme, and the `material_ui` import migration.
