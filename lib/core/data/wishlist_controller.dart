import 'app_database.dart';
import 'auth_controller.dart';
import 'catalog.dart';
import 'models.dart';
import 'user_data_controller.dart';

/// The fragrances the user liked (the heart button).
/// Saved in the local database, separately for each user.
class WishlistController extends UserDataController {
  WishlistController(super.auth, super.appDb);

  final List<Product> _products = [];

  List<Product> get wishlist => List.unmodifiable(_products);

  bool isWished(Product product) => _products.any((p) => productKey(p) == productKey(product));

  void toggleWish(Product product) {
    if (isWished(product)) {
      _products.removeWhere((p) => productKey(p) == productKey(product));
    } else {
      _products.add(product);
    }
    _changed();
  }

  void clearWishlist() {
    _products.clear();
    _changed();
  }

  // ---- saving and loading -------------------------------------------------

  @override
  void clearData() => _products.clear();

  void _changed() {
    notifyListeners();
    final id = userId;
    if (id == null) return;
    final keys = [for (final product in _products) productKey(product)]; // copy now
    enqueue(() => _save(id, keys));
  }

  Future<void> _save(String id, List<String> keys) async {
    final db = await appDb.database;
    // Small list: replace the user's rows inside one transaction.
    await db.transaction((txn) async {
      await txn.delete('wishlist', where: 'user_id = ?', whereArgs: [id]);
      for (var i = 0; i < keys.length; i++) {
        await txn.insert('wishlist', {'user_id': id, 'product_key': keys[i], 'position': i});
      }
    });
  }

  @override
  Future<void> loadData(String id) async {
    final db = await appDb.database;
    final rows = await db.query('wishlist', where: 'user_id = ?', whereArgs: [id], orderBy: 'position');
    if (userId != id) return; // the user changed while we were reading
    _products
      ..clear()
      ..addAll(rows.map((row) => productFromKey(row['product_key'] as String)).whereType<Product>());
    notifyListeners();
  }
}

/// The one app-wide instance.
final wishlistController = WishlistController(authController, appDatabase);
