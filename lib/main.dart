import 'package:flutter/material.dart';

import 'app.dart';
import 'core/core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await authController.init(); // restore the last signed-in user
  runApp(const BlindBuyApp());
}
