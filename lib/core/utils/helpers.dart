import 'package:flutter/material.dart';

/// 1234.5 -> "$1234.50"
String money(double value) => '\$${value.toStringAsFixed(2)}';

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
