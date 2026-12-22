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

Done: splash, onboarding, sign in/up, forgot-password flow (4), main shell
(floating nav + drawer), Home, Collections, Search, Profile.

Placeholders (`ComingSoonScreen` in `app.dart`): product, brand, shop, cart,
checkout (3 steps + confirmed), orders, track order, notifications, wishlist,
settings, learn.
