import 'app_database.dart';
import 'auth_controller.dart';
import 'cart_controller.dart';
import 'catalog.dart';
import 'mock_data.dart';
import 'models.dart';
import 'user_data_controller.dart';

/// The user's placed orders. Saved in the local database, separately for each user.
class OrdersController extends UserDataController {
  OrdersController(super.auth, super.appDb, this._cart);

  final CartController _cart; // placeOrder turns this cart into an order

  final List<Order> _orders = []; // newest first

  List<Order> get orders => List.unmodifiable(_orders);

  /// Turns the cart into an order using the given address and card plus the
  /// delivery option chosen in checkout, saves it, and empties the cart.
  Future<Order> placeOrder({required Address address, required SavedCard card}) {
    final id = userId;
    if (id == null || _cart.cart.isEmpty) throw StateError('Nothing to order');
    // Copy everything now: the cart may change before the save runs.
    final lines = _cart.cart;
    final delivery = deliveryOptions[_cart.deliveryIndex];
    final subtotal = _cart.subtotal;
    final shipping = _cart.shipping;
    final placedAt = DateTime.now();

    return enqueue(() async {
      final db = await appDb.database;
      final orderId = await db.transaction((txn) async {
        final newId = await txn.insert('orders', {
          'user_id': id,
          'placed_at': placedAt.millisecondsSinceEpoch,
          'address_name': address.name,
          'address_line': address.line,
          'address_label': address.label,
          'delivery_title': delivery.title,
          'eta_days': delivery.days,
          'payment_title': card.title,
          'subtotal': subtotal,
          'shipping': shipping,
        });
        for (var i = 0; i < lines.length; i++) {
          await txn.insert('order_items', {
            'order_id': newId,
            'product_key': productKey(lines[i].product),
            'quantity': lines[i].quantity,
            'unit_price': lines[i].product.price,
            'position': i,
          });
        }
        return newId;
      });
      final order = Order(
        id: orderId,
        placedAt: placedAt,
        items: [for (final line in lines) OrderItem(line.product, line.quantity, line.product.price)],
        address: address,
        deliveryTitle: delivery.title,
        etaDays: delivery.days,
        paymentTitle: card.title,
        subtotal: subtotal,
        shipping: shipping,
      );
      if (userId == id) {
        _orders.insert(0, order);
        _cart.clearCart(); // the order is saved, so the cart is empty again
        notifyListeners();
      }
      return order;
    });
  }

  /// Deletes every saved order of the signed-in user.
  Future<void> clearOrders() {
    final id = userId;
    if (id == null) return Future.value();
    _orders.clear();
    notifyListeners();
    return enqueue(() async {
      // Order items are deleted with their order (foreign key cascade).
      await (await appDb.database).delete('orders', where: 'user_id = ?', whereArgs: [id]);
    });
  }

  // ---- loading ------------------------------------------------------------

  @override
  void clearData() => _orders.clear();

  @override
  Future<void> loadData(String id) async {
    final db = await appDb.database;
    final orderRows = await db.query('orders', where: 'user_id = ?', whereArgs: [id], orderBy: 'placed_at DESC, id DESC');
    final itemRows = await db.rawQuery(
      'SELECT * FROM order_items WHERE order_id IN (SELECT id FROM orders WHERE user_id = ?) ORDER BY position',
      [id],
    );
    if (userId != id) return; // the user changed while we were reading
    _orders
      ..clear()
      ..addAll([
        for (final row in orderRows) _orderFromRows(row, itemRows.where((item) => item['order_id'] == row['id'])),
      ]);
    notifyListeners();
  }

  Order _orderFromRows(Map<String, Object?> row, Iterable<Map<String, Object?>> itemRows) {
    final items = <OrderItem>[];
    for (final item in itemRows) {
      final product = productFromKey(item['product_key'] as String);
      if (product != null) {
        items.add(OrderItem(product, item['quantity'] as int, (item['unit_price'] as num).toDouble()));
      }
    }
    return Order(
      id: row['id'] as int,
      placedAt: DateTime.fromMillisecondsSinceEpoch(row['placed_at'] as int),
      items: items,
      address: Address(
        name: row['address_name'] as String,
        line: row['address_line'] as String,
        label: row['address_label'] as String,
      ),
      deliveryTitle: row['delivery_title'] as String,
      etaDays: row['eta_days'] as int,
      paymentTitle: row['payment_title'] as String,
      subtotal: (row['subtotal'] as num).toDouble(),
      shipping: (row['shipping'] as num).toDouble(),
    );
  }
}

/// The one app-wide instance.
final ordersController = OrdersController(authController, appDatabase, cartController);
