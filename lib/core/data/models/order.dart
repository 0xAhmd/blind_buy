import '../../utils/date_format.dart';
import 'product.dart';
import 'wallet.dart';

/// The four stages of an order.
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

/// A placed order.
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

/// One line of the tracking history.
class TrackingEvent {
  const TrackingEvent({required this.title, required this.place, required this.time});

  final String title;
  final String place;
  final String time;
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
