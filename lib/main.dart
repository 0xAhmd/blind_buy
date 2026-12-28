import 'package:flutter/material.dart';

import 'app.dart';
import 'core/core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await authController.init(); // restore the last signed-in user
  await cartController.init(); // then that user's saved cart
  await wishlistController.init(); // and wishlist
  await ordersController.init(); // and orders
  await walletController.init(); // and saved addresses and cards
  await settingsController.init(); // and the app settings
  await themeController.init(); // and dark / light mode
  runApp(const BlindBuyApp());
}
