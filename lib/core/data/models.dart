import 'package:flutter/material.dart';

/// Simple UI models. No backend yet, so these only carry what the screens show.
class Product {
  const Product({
    required this.brand,
    required this.name,
    required this.tint,
    this.image,
    this.hero,
    this.price = 370,
    this.size = '50ml',
  });

  final String brand;
  final String name;
  final Color tint; // placeholder color when [image] is null
  final String? image; // square thumbnail asset
  final String? hero; // wide header asset for the product page
  final double price;
  final String size;

  String get priceLabel => '\$${price.toStringAsFixed(0)} · $size';
}

enum OrderStatus { placed, confirmed, shipped, delivered }

class Order {
  const Order({
    required this.id,
    required this.date,
    required this.status,
    required this.product,
    required this.quantity,
  });

  final String id;
  final String date;
  final OrderStatus status;
  final Product product;
  final int quantity;

  /// Index of the last completed tracker step (0..3).
  int get step => status.index;

  String get statusLabel => switch (status) {
        OrderStatus.placed => 'Placed',
        OrderStatus.confirmed => 'Confirmed',
        OrderStatus.shipped => 'Shipped',
        OrderStatus.delivered => 'Delivered',
      };

  double get total => product.price * quantity;
}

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

class Article {
  const Article({required this.category, required this.title, this.readTime = '4 min read'});

  final String category;
  final String title;
  final String readTime;
}

class Address {
  const Address({required this.name, required this.line, required this.label});

  final String name;
  final String line;
  final String label; // Home / Work
}

class SavedCard {
  const SavedCard({required this.title, required this.expiry, this.isDefault = false});

  final String title;
  final String expiry;
  final bool isDefault;
}

class Accord {
  const Accord(this.name, this.value);

  final String name;
  final double value; // 0..1
}

class TrackingEvent {
  const TrackingEvent({required this.title, required this.place, required this.time});

  final String title;
  final String place;
  final String time;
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
