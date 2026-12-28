import 'package:flutter/material.dart';

import '../utils/date_format.dart';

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

/// Price breakdown. Promo BLINDBUY15 = 15% off, VAT = 14% of the discounted price.
class OrderTotals {
  const OrderTotals(this.subtotal, {this.shipping = 0});

  final double subtotal;
  final double shipping;

  double get discount => subtotal * 0.15;
  double get vat => (subtotal - discount) * 0.14;
  double get total => subtotal - discount + vat + shipping;
}

/// One product in an order. [unitPrice] is the price when the order was placed.
class OrderItem {
  const OrderItem(this.product, this.quantity, this.unitPrice);

  final Product product;
  final int quantity;
  final double unitPrice;

  double get total => unitPrice * quantity;
}

class Order {
  const Order({
    required this.id,
    required this.placedAt,
    required this.items,
    required this.address,
    required this.deliveryTitle,
    required this.etaDays,
    required this.paymentTitle,
    required this.subtotal,
    required this.shipping,
  });

  final int id;
  final DateTime placedAt;
  final List<OrderItem> items;
  final Address address;
  final String deliveryTitle;
  final int etaDays;
  final String paymentTitle;
  final double subtotal;
  final double shipping;

  /// "BB-1001"
  String get number => 'BB-${1000 + id}';
  String get trackingNumber => 'BBX${id.toString().padLeft(6, '0')}EG';

  OrderTotals get totals => OrderTotals(subtotal, shipping: shipping);
  double get total => totals.total;
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
  DateTime get estimatedDelivery => placedAt.add(Duration(days: etaDays));

  // There is no real courier, so the status moves forward with time.
  // Minutes after placing: confirmed at 1, shipped at 3, delivered at 6.
  static const stepMinutes = [0, 1, 3, 6];

  DateTime stepTime(OrderStatus status) => placedAt.add(Duration(minutes: stepMinutes[status.index]));

  OrderStatus statusAt(DateTime now) {
    var status = OrderStatus.placed;
    for (final candidate in OrderStatus.values) {
      if (!now.isBefore(stepTime(candidate))) status = candidate;
    }
    return status;
  }

  OrderStatus get status => statusAt(DateTime.now());

  /// Index of the last completed tracker step (0..3).
  int get step => status.index;

  String get statusLabel => switch (status) {
        OrderStatus.placed => 'Placed',
        OrderStatus.confirmed => 'Confirmed',
        OrderStatus.shipped => 'Shipped',
        OrderStatus.delivered => 'Delivered',
      };

  /// Tracking history so far, newest first.
  List<TrackingEvent> timeline(DateTime now) {
    final events = <TrackingEvent>[];
    for (final status in OrderStatus.values) {
      if (now.isBefore(stepTime(status))) break;
      events.add(TrackingEvent(
        title: _eventTitle(status),
        place: _eventPlace(status),
        time: formatDateTime(stepTime(status), now),
      ));
    }
    return events.reversed.toList();
  }

  String _eventTitle(OrderStatus status) => switch (status) {
        OrderStatus.placed => 'Order Placed',
        OrderStatus.confirmed => 'Order Confirmed',
        OrderStatus.shipped => 'Package Shipped',
        OrderStatus.delivered => 'Delivered',
      };

  String _eventPlace(OrderStatus status) => switch (status) {
        OrderStatus.placed => 'Blind Buy app',
        OrderStatus.confirmed => 'Blind Buy Fulfillment Center, Cairo',
        OrderStatus.shipped => 'Cairo Sortation Facility',
        OrderStatus.delivered => address.line,
      };
}

/// A way to deliver an order, chosen in checkout.
class DeliveryOption {
  const DeliveryOption({
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.cost,
    required this.days,
  });

  final String title; // "Standard Delivery"
  final String subtitle; // "3–5 business days"
  final String priceLabel; // what the customer sees: "Free" or "+$10"
  final double cost; // added to the order total
  final int days; // delivery time, used for the estimated date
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

class Address {
  const Address({this.id, required this.name, required this.line, required this.label, this.isDefault = false});

  final int? id; // null until saved in the database
  final String name;
  final String line;
  final String label; // Home / Work / Other
  final bool isDefault;
}

/// A saved payment card. Only the last 4 digits are kept, never the full number or CVV.
class SavedCard {
  const SavedCard({
    this.id,
    required this.holder,
    required this.brand,
    required this.last4,
    required this.expMonth,
    required this.expYear,
    this.isDefault = false,
  });

  final int? id;
  final String holder;
  final String brand; // Visa / Mastercard / Amex / Card
  final String last4;
  final int expMonth;
  final int expYear; // four digits, e.g. 2027
  final bool isDefault;

  String get title => '$brand ending in $last4';
  String get expiryShort => '${_two(expMonth)}/${_two(expYear % 100)}';
  String get expiry => 'Expires $expiryShort';
  String get maskedNumber => '••••  ••••  ••••  $last4';
}

String _two(int number) => number.toString().padLeft(2, '0');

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
