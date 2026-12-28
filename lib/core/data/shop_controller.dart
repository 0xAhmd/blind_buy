import 'dart:async';

import 'package:flutter/foundation.dart';

import 'app_database.dart';
import 'auth_controller.dart';
import 'mock_data.dart';
import 'models.dart';

/// One product in the cart and how many of it.
class CartLine {
  const CartLine(this.product, this.quantity);

  final Product product;
  final int quantity;

  double get total => product.price * quantity;
}

String productKey(Product product) => '${product.brand}|${product.name}';

// The database only stores a product key; this list turns the key back into a Product.
const _catalog = [
  bleuDeChanel,
  hawasIce,
  oudWood,
  hommeIntense,
  pacificChill,
  leBeauNarcisse,
  godOfFire,
  aventus,
  hommeCologne,
  sauvageElixir,
  missDior,
];

Product? _productFromKey(String key) {
  for (final product in _catalog) {
    if (productKey(product) == key) return product;
  }
  return null;
}

/// Cart, wishlist and the checkout choices, shared by every screen.
/// Cart and wishlist are saved in the local database, separately for each user.
class ShopController extends ChangeNotifier {
  ShopController(this._auth, this._appDb) {
    _auth.addListener(_onAuthChanged);
  }

  final AuthController _auth;
  final AppDatabase _appDb;
  String? _userId;

  // Loads and saves run one after another so they can never overlap.
  Future<void> _pending = Future.value();

  /// Completes when every load and save started so far has finished.
  Future<void> get ready => _pending;

  final List<CartLine> _cart = [];
  final List<Product> _wishlist = [];
  final List<Order> _orders = []; // newest first

  // Delivery choice for checkout (index into deliveryOptions).
  // The address and card choices live in WalletController.
  int deliveryIndex = 0;

  // ---- reading ------------------------------------------------------------

  List<CartLine> get cart => List.unmodifiable(_cart);
  List<Product> get wishlist => List.unmodifiable(_wishlist);
  List<Order> get orders => List.unmodifiable(_orders);

  /// Total number of bottles (a line with quantity 2 counts as 2).
  int get itemCount => _cart.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => _cart.fold(0, (sum, line) => sum + line.total);
  double get shipping => deliveryOptions[deliveryIndex].cost;

  bool isWished(Product product) => _wishlist.any((p) => productKey(p) == productKey(product));

  // ---- changing -----------------------------------------------------------

  void addToCart(Product product, [int quantity = 1]) {
    final index = _cart.indexWhere((line) => productKey(line.product) == productKey(product));
    if (index < 0) {
      _cart.add(CartLine(product, quantity));
    } else {
      _cart[index] = CartLine(product, _cart[index].quantity + quantity);
    }
    _changed();
  }

  void removeFromCart(Product product) {
    _cart.removeWhere((line) => productKey(line.product) == productKey(product));
    _changed();
  }

  void clearCart() {
    _cart.clear();
    _changed();
  }

  void clearWishlist() {
    _wishlist.clear();
    _changed();
  }

  /// Deletes every saved order of the signed-in user.
  Future<void> clearOrders() {
    final userId = _userId;
    if (userId == null) return Future.value();
    _orders.clear();
    notifyListeners();
    final done = Completer<void>();
    _enqueue(() async {
      try {
        // Order items are deleted with their order (foreign key cascade).
        await (await _appDb.database).delete('orders', where: 'user_id = ?', whereArgs: [userId]);
        done.complete();
      } catch (error, stack) {
        done.completeError(error, stack);
      }
    });
    return done.future;
  }

  void toggleWish(Product product) {
    if (isWished(product)) {
      _wishlist.removeWhere((p) => productKey(p) == productKey(product));
    } else {
      _wishlist.add(product);
    }
    _changed();
  }

  /// Turns the cart into an order using the given address and card plus the
  /// delivery option chosen in checkout, saves it, and empties the cart.
  Future<Order> placeOrder({required Address address, required SavedCard card}) {
    final userId = _userId;
    if (userId == null || _cart.isEmpty) throw StateError('Nothing to order');
    final lines = List.of(_cart);
    final delivery = deliveryOptions[deliveryIndex];
    final payment = card.title;
    final subtotal = this.subtotal;
    final shipping = this.shipping;
    final placedAt = DateTime.now();
    final result = Completer<Order>();

    _enqueue(() async {
      try {
        final db = await _appDb.database;
        final orderId = await db.transaction((txn) async {
          final id = await txn.insert('orders', {
            'user_id': userId,
            'placed_at': placedAt.millisecondsSinceEpoch,
            'address_name': address.name,
            'address_line': address.line,
            'address_label': address.label,
            'delivery_title': delivery.title,
            'eta_days': delivery.days,
            'payment_title': payment,
            'subtotal': subtotal,
            'shipping': shipping,
          });
          for (var i = 0; i < lines.length; i++) {
            await txn.insert('order_items', {
              'order_id': id,
              'product_key': productKey(lines[i].product),
              'quantity': lines[i].quantity,
              'unit_price': lines[i].product.price,
              'position': i,
            });
          }
          await txn.delete('cart_items', where: 'user_id = ?', whereArgs: [userId]);
          return id;
        });
        final order = Order(
          id: orderId,
          placedAt: placedAt,
          items: [for (final line in lines) OrderItem(line.product, line.quantity, line.product.price)],
          address: address,
          deliveryTitle: delivery.title,
          etaDays: delivery.days,
          paymentTitle: payment,
          subtotal: subtotal,
          shipping: shipping,
        );
        if (_userId == userId) {
          _orders.insert(0, order);
          _cart.clear();
          notifyListeners();
        }
        result.complete(order);
      } catch (error, stack) {
        result.completeError(error, stack);
      }
    });
    return result.future;
  }

  /// Call once at startup, after `authController.init()`, to load the saved data.
  Future<void> init() {
    _onAuthChanged();
    return _pending;
  }

  // ---- saving and loading -------------------------------------------------

  void _onAuthChanged() {
    final id = _auth.user?.id;
    if (id == _userId) return;
    _userId = id;
    _cart.clear();
    _wishlist.clear();
    _orders.clear();
    deliveryIndex = 0;
    notifyListeners();
    if (id != null) _enqueue(() => _read(id));
  }

  void _enqueue(Future<void> Function() job) {
    // A failed job is logged instead of blocking every job after it.
    _pending = _pending.then((_) => job()).catchError((Object error) {
      debugPrint('ShopController database error: $error');
    });
  }

  void _changed() {
    notifyListeners();
    final id = _userId;
    if (id == null) return;
    // Copy now: the lists may change again before the save runs.
    final cart = List.of(_cart); // CartLine never changes, so a copy of the list is enough
    final wishlist = [for (final product in _wishlist) productKey(product)];
    _enqueue(() => _write(id, cart, wishlist));
  }

  Future<void> _write(String id, List<CartLine> cart, List<String> wishlist) async {
    final db = await _appDb.database;
    // Small lists: replace the user's rows inside one transaction.
    await db.transaction((txn) async {
      await txn.delete('cart_items', where: 'user_id = ?', whereArgs: [id]);
      await txn.delete('wishlist', where: 'user_id = ?', whereArgs: [id]);
      for (var i = 0; i < cart.length; i++) {
        await txn.insert('cart_items', {
          'user_id': id,
          'product_key': productKey(cart[i].product),
          'quantity': cart[i].quantity,
          'position': i,
        });
      }
      for (var i = 0; i < wishlist.length; i++) {
        await txn.insert('wishlist', {'user_id': id, 'product_key': wishlist[i], 'position': i});
      }
    });
  }

  Future<void> _read(String id) async {
    final db = await _appDb.database;
    final cartRows = await db.query('cart_items', where: 'user_id = ?', whereArgs: [id], orderBy: 'position');
    final wishRows = await db.query('wishlist', where: 'user_id = ?', whereArgs: [id], orderBy: 'position');
    final orderRows = await db.query('orders', where: 'user_id = ?', whereArgs: [id], orderBy: 'placed_at DESC, id DESC');
    final itemRows = await db.rawQuery(
      'SELECT * FROM order_items WHERE order_id IN (SELECT id FROM orders WHERE user_id = ?) ORDER BY position',
      [id],
    );
    if (_userId != id) return; // the user changed while we were reading
    _cart.clear();
    for (final row in cartRows) {
      final product = _productFromKey(row['product_key'] as String);
      if (product != null) _cart.add(CartLine(product, row['quantity'] as int));
    }
    _wishlist
      ..clear()
      ..addAll(wishRows.map((row) => _productFromKey(row['product_key'] as String)).whereType<Product>());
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
      final product = _productFromKey(item['product_key'] as String);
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
final shopController = ShopController(authController, appDatabase);
