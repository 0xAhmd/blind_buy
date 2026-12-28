# Blind Buy

A fragrance discovery and shopping app built with Flutter. Everything is saved on the device with SQLite, so there is no server.

## Features

- **Accounts:** sign up, sign in with "remember me", forgot password with a 5-digit code, edit profile, change password and delete account
- **Browsing:** home, shop by mood, search, shop, product and brand pages, collections
- **Shopping:** cart, wishlist and a checkout with address, payment and review steps
- **Orders:** order history, package tracking and a map view
- **Wallet:** saved delivery addresses and payment cards
- **More:** articles about perfume, notifications, privacy, terms, help, and light or dark mode

Each user has their own cart, wishlist, orders, addresses, cards and settings.

## Run the app

You need the Flutter SDK and an Android or iOS device or emulator.

```bash
git clone https://github.com/0xAhmd/blind_buy.git
cd blind_buy
git checkout Dev
flutter pub get
flutter run
```

The app uses `sqflite`, which this project sets up for Android and iOS only.

## Test the app

```bash
flutter analyze
flutter test
```

On Fedora, if the tests cannot find SQLite, run `sudo dnf install sqlite-devel`.

`flutter analyze` may report that `package:flutter/material.dart` is deprecated on newer Flutter versions. These are information messages, not errors.

The message `_SpyController database error: Bad state: boom` during tests is expected. One test makes a job fail on purpose.

## Project structure

```
lib/
  main.dart     loads saved data and starts the app
  app.dart      theme and named routes
  core/         shared data, theme, helpers and widgets
  features/     one folder for each part of the app
test/           automated tests
```

See [ARCHITECTURE.md](ARCHITECTURE.md) for the full folder map and how data flows.

## How it works

- **State:** each controller is a `ChangeNotifier`, and screens rebuild with `ListenableBuilder`.
- **Navigation:** named routes, listed in `lib/core/routes.dart`.
- **Database:** SQLite, opened in `lib/core/data/app_database.dart`.
- **Security:** passwords are stored as salted SHA-256 hashes. Only the last 4 digits of a card are saved, never the CVV.

## Packages

| Package | Used for |
|---|---|
| `google_fonts` | Fonts |
| `sqflite` | Local database |
| `crypto` | Password hashing |
| `sqflite_common_ffi` | Running database tests on a computer |

## Demo limitations

This is a student project, so some parts are simulated:

- The password reset code is shown on screen instead of being emailed.
- Payments are not real.
- Order status moves forward with time: confirmed after 1 minute, shipped after 3 and delivered after 6.
- The map is a picture, not a live map.
- Products, offers, notifications and some profile and collection numbers are sample data.
