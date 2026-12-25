import 'package:flutter/material.dart';

import '../data/auth_controller.dart';
import '../routes.dart';

/// 1234.5 -> "$1234.50"
String money(double value) => '\$${value.toStringAsFixed(2)}';

void showSnack(BuildContext context, String message, {Duration duration = const Duration(seconds: 4)}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message), duration: duration));
}

/// Signs out, then clears every screen and shows Sign In.
Future<void> signOutAndGoToSignIn(BuildContext context) async {
  final navigator = Navigator.of(context); // grabbed before the await
  await authController.signOut();
  navigator.pushNamedAndRemoveUntil(Routes.signIn, (_) => false);
}

/// Asks "are you sure?" and returns true only if the user taps the action button.
Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String message,
  String action = 'Delete',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(context, true), child: Text(action)),
      ],
    ),
  );
  return result ?? false;
}
