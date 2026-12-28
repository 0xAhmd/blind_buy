import 'app_database.dart';
import 'auth_controller.dart';
import 'catalog.dart';
import 'mock_data.dart';
import 'models.dart';
import 'user_data_controller.dart';

/// One product in the cart and how many of it.
class CartLine {
  const CartLine(this.product, this.quantity);

  final Product product;
  final int quantity;

  double get total => product.price * quantity;
}

/// The shopping cart and the delivery option chosen in checkout.
/// The cart is saved in the local database, separately for each user.
/// (The address and card choices live in WalletController.)
class CartController extends UserDataController {
  CartController(super.auth, super.appDb);

  final List<CartLine> _lines = [];

  /// Delivery choice for checkout (index into [deliveryOptions]).
  int deliveryIndex = 0;

  // ---- reading ------------------------------------------------------------

  List<CartLine> get cart => List.unmodifiable(_lines);

  /// Total number of bottles (a line with quantity 2 counts as 2).
  int get itemCount => _lines.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => _lines.fold(0, (sum, line) => sum + line.total);
  double get shipping => deliveryOptions[deliveryIndex].cost;

  // ---- changing -----------------------------------------------------------

  void addToCart(Product product, [int quantity = 1]) {
    final index = _lines.indexWhere((line) => productKey(line.product) == productKey(product));
    if (index < 0) {
      _lines.add(CartLine(product, quantity));
    } else {
      _lines[index] = CartLine(product, _lines[index].quantity + quantity);
    }
    _changed();
  }

  void removeFromCart(Product product) {
    _lines.removeWhere((line) => productKey(line.product) == productKey(product));
    _changed();
  }

  void clearCart() {
    _lines.clear();
    _changed();
  }

  // ---- saving and loading -------------------------------------------------

  @override
  void clearData() {
    _lines.clear();
    deliveryIndex = 0;
  }

  void _changed() {
    notifyListeners();
    final id = userId;
    if (id == null) return;
    final lines = List.of(_lines); // copy now: the cart may change before the save runs
    enqueue(() => _save(id, lines));
  }

  Future<void> _save(String id, List<CartLine> lines) async {
    final db = await appDb.database;
    // Small list: replace the user's rows inside one transaction.
    await db.transaction((txn) async {
      await txn.delete('cart_items', where: 'user_id = ?', whereArgs: [id]);
      for (var i = 0; i < lines.length; i++) {
        await txn.insert('cart_items', {
          'user_id': id,
          'product_key': productKey(lines[i].product),
          'quantity': lines[i].quantity,
          'position': i,
        });
      }
    });
  }

  @override
  Future<void> loadData(String id) async {
    final db = await appDb.database;
    final rows = await db.query('cart_items', where: 'user_id = ?', whereArgs: [id], orderBy: 'position');
    if (userId != id) return; // the user changed while we were reading
    _lines.clear();
    for (final row in rows) {
      final product = productFromKey(row['product_key'] as String);
      if (product != null) _lines.add(CartLine(product, row['quantity'] as int));
    }
    notifyListeners();
  }
}

/// The one app-wide instance.
final cartController = CartController(authController, appDatabase);
