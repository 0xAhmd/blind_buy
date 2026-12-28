# How Blind Buy is organised

Blind Buy is a fragrance discovery and shopping app. Data is saved on the device with SQLite.

## Folder map

| Folder | What is inside |
|---|---|
| `lib/main.dart` | Loads the saved data, then starts the app |
| `lib/app.dart` | The app widget, theme and named routes |
| `lib/core/` | Code shared by every feature (`core.dart` imports it all) |
| `lib/core/data/` | Controllers, the database and the sample data |
| `lib/core/data/models/` | Product, order and wallet classes |
| `lib/core/theme/` | Colors, text styles, light and dark themes |
| `lib/core/utils/` | Date formatting, input validation and small helpers |
| `lib/core/widgets/` | Widgets used by more than one screen |
| `lib/features/auth/` | Sign in, sign up and forgot password |
| `lib/features/cart/` | The cart |
| `lib/features/checkout/` | Address, payment, review and confirmation |
| `lib/features/collections/` | Collections |
| `lib/features/home/` | Home tab and mood pages |
| `lib/features/learn/` | Articles about perfume |
| `lib/features/notifications/` | Notifications list |
| `lib/features/onboarding/` | Splash and intro screens |
| `lib/features/orders/` | Order list, tracking and map |
| `lib/features/product/` | Product and brand pages |
| `lib/features/profile/` | Profile tab |
| `lib/features/search/` | Search |
| `lib/features/settings/` | Settings, account, privacy, help and terms |
| `lib/features/shell/` | Bottom bar and side drawer |
| `lib/features/shop/` | Shop tab |
| `lib/features/wallet/` | Saved addresses and cards |
| `lib/features/wishlist/` | Wishlist |
| `test/` | Automated tests |

A `widgets/` folder inside a feature holds the pieces of that feature's screens.

## How data flows

```
screen  ->  controller  ->  database
screen  <-  controller      (notifyListeners)
```

1. The user taps something on a **screen**.
2. The screen calls a method on a **controller**, for example `cartController.addToCart(product)`.
3. The controller updates its list and calls `notifyListeners()`.
4. Every `ListenableBuilder` listening to that controller redraws.
5. The controller saves the change in the **database**.

Signing in and out goes through `authController`, which uses `AuthRepository` to talk to the database.

## The controllers

| Controller | Looks after |
|---|---|
| `authController` | The signed-in user |
| `cartController` | Cart and delivery choice |
| `wishlistController` | Wishlist |
| `ordersController` | Placed orders |
| `walletController` | Addresses and cards |
| `settingsController` | App settings |
| `themeController` | Light or dark mode |

Each user has their own data. `UserDataController` reloads it when someone signs in or out.
