import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

// Saved carts only store a product key; this list turns the key back into a Product.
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
/// Cart and wishlist are saved on the device, separately for each signed-in user.
class ShopController extends ChangeNotifier {
  ShopController(this._auth) {
    _auth.addListener(_onAuthChanged);
  }

  static const _prefix = 'shop_data_';

  final AuthController _auth;
  String? _userId;

  // Loads and saves run one after another so they can never overlap.
  Future<void> _pending = Future.value();

  /// Completes when every load and save started so far has finished.
  Future<void> get ready => _pending;

  final List<CartLine> _cart = [];
  final List<Product> _wishlist = [];

  // Checkout choices (indexes into addresses / deliveryOptions / savedCards).
  int addressIndex = 0;
  int deliveryIndex = 0;
  int cardIndex = 0;

  // ---- reading ------------------------------------------------------------

  List<CartLine> get cart => List.unmodifiable(_cart);
  List<Product> get wishlist => List.unmodifiable(_wishlist);

  /// Total number of bottles (a line with quantity 2 counts as 2).
  int get itemCount => _cart.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => _cart.fold(0, (sum, line) => sum + line.total);
  double get shipping => deliveryOptions[deliveryIndex].$4;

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

  void toggleWish(Product product) {
    if (isWished(product)) {
      _wishlist.removeWhere((p) => productKey(p) == productKey(product));
    } else {
      _wishlist.add(product);
    }
    _changed();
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
    addressIndex = deliveryIndex = cardIndex = 0;
    notifyListeners();
    if (id != null) _enqueue(() => _read(id));
  }

  void _enqueue(Future<void> Function() job) {
    _pending = _pending.then((_) => job());
  }

  void _changed() {
    notifyListeners();
    final id = _userId;
    if (id == null) return;
    final json = jsonEncode({
      'cart': [
        for (final line in _cart) {'key': productKey(line.product), 'qty': line.quantity},
      ],
      'wishlist': [for (final product in _wishlist) productKey(product)],
    });
    _enqueue(() async {
      await (await SharedPreferences.getInstance()).setString('$_prefix$id', json);
    });
  }

  Future<void> _read(String id) async {
    final raw = (await SharedPreferences.getInstance()).getString('$_prefix$id');
    if (raw == null || _userId != id) return; // nothing saved, or the user already changed
    final data = jsonDecode(raw) as Map<String, dynamic>;
    _cart.clear();
    for (final item in data['cart'] as List) {
      final product = _productFromKey(item['key'] as String);
      if (product != null) _cart.add(CartLine(product, item['qty'] as int));
    }
    _wishlist
      ..clear()
      ..addAll((data['wishlist'] as List).map((key) => _productFromKey(key as String)).whereType<Product>());
    notifyListeners();
  }
}

/// The one app-wide instance.
final shopController = ShopController(authController);
