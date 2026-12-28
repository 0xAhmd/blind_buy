import 'package:flutter/material.dart';

// Shop, order and wallet models live in models/ and are shared from here.
export 'models/order.dart';
export 'models/product.dart';
export 'models/wallet.dart';

/// One entry on the Notifications screen.
class AppNotification {
  const AppNotification({
    required this.group,
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
  });

  final String group; // Today / Yesterday / This Week
  final IconData icon;
  final String title;
  final String message;
  final String time;
}

/// A short article on the Learn screen.
class Article {
  const Article({
    required this.category,
    required this.title,
    this.readTime = '4 min read',
    this.body = const [],
  });

  final String category;
  final String title;
  final String readTime;
  final List<String> body; // paragraphs
}


/// The signed-in user.
class AppUser {
  const AppUser({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;

  /// "@ahmed" from "ahmed@mail.com"
  String get handle => '@${email.split('@').first}';
  String get firstName => name.trim().split(' ').first;
}

/// Passed from the OTP screen to the new-password screen.
class ResetArgs {
  const ResetArgs({required this.email, required this.code});

  final String email;
  final String code;
}
