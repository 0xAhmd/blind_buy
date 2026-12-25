import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

import '../utils/validators.dart';
import 'app_database.dart';
import 'auth_controller.dart';
import 'models.dart';

/// The signed-in user's saved addresses and payment cards, plus which ones are
/// selected in checkout. Saved in the local database, separately for each user.
class WalletController extends ChangeNotifier {
  WalletController(this._auth, this._appDb) {
    _auth.addListener(_onAuthChanged);
  }

  final AuthController _auth;
  final AppDatabase _appDb;
  String? _userId;

  Future<void> _loading = Future.value();

  /// Completes when the latest load has finished.
  Future<void> get ready => _loading;

  List<Address> _addresses = [];
  List<SavedCard> _cards = [];
  int? _selectedAddressId;
  int? _selectedCardId;

  // ---- reading ------------------------------------------------------------

  List<Address> get addresses => List.unmodifiable(_addresses);
  List<SavedCard> get cards => List.unmodifiable(_cards);

  Address? get defaultAddress => _addresses.where((a) => a.isDefault).firstOrNull ?? _addresses.firstOrNull;
  SavedCard? get defaultCard => _cards.where((c) => c.isDefault).firstOrNull ?? _cards.firstOrNull;

  /// The address picked in checkout, or the default one if nothing was picked.
  Address? get selectedAddress => _addresses.where((a) => a.id == _selectedAddressId).firstOrNull ?? defaultAddress;
  SavedCard? get selectedCard => _cards.where((c) => c.id == _selectedCardId).firstOrNull ?? defaultCard;

  void selectAddress(Address address) {
    _selectedAddressId = address.id;
    notifyListeners();
  }

  void selectCard(SavedCard card) {
    _selectedCardId = card.id;
    notifyListeners();
  }

  // ---- addresses ----------------------------------------------------------

  /// Adds a new address, or updates [id]. The first address is always the default.
  Future<Address> saveAddress({
    int? id,
    required String name,
    required String line,
    required String label,
    bool makeDefault = false,
  }) async {
    final userId = _requireUser();
    final db = await _appDb.database;
    final savedId = await db.transaction((txn) async {
      final isFirst = await _count(txn, 'addresses', userId) == 0;
      final values = {'label': label, 'name': name.trim(), 'line': line.trim()};
      final int rowId;
      if (id == null) {
        rowId = await txn.insert('addresses', {...values, 'user_id': userId, 'is_default': 0});
      } else {
        await txn.update('addresses', values, where: 'id = ? AND user_id = ?', whereArgs: [id, userId]);
        rowId = id;
      }
      if (makeDefault || isFirst) await _setDefault(txn, 'addresses', userId, rowId);
      return rowId;
    });
    if (id == null) _selectedAddressId = savedId; // a new address becomes the checkout choice
    await _load(userId);
    return _addresses.firstWhere((a) => a.id == savedId);
  }

  Future<void> setDefaultAddress(Address address) async {
    final userId = _requireUser();
    final db = await _appDb.database;
    await db.transaction((txn) => _setDefault(txn, 'addresses', userId, address.id!));
    await _load(userId);
  }

  Future<void> deleteAddress(Address address) async {
    final userId = _requireUser();
    final db = await _appDb.database;
    await db.transaction((txn) async {
      await txn.delete('addresses', where: 'id = ? AND user_id = ?', whereArgs: [address.id, userId]);
      await _ensureDefault(txn, 'addresses', userId);
    });
    await _load(userId);
  }

  // ---- cards --------------------------------------------------------------

  /// Saves a card. Only the brand and the last 4 digits are stored.
  Future<SavedCard> addCard({
    required String holder,
    required String number,
    required int expMonth,
    required int expYear,
    bool makeDefault = false,
  }) async {
    final userId = _requireUser();
    final digits = cardDigits(number);
    final db = await _appDb.database;
    final savedId = await db.transaction((txn) async {
      final isFirst = await _count(txn, 'cards', userId) == 0;
      final rowId = await txn.insert('cards', {
        'user_id': userId,
        'holder': holder.trim(),
        'brand': cardBrand(digits),
        'last4': digits.substring(digits.length - 4),
        'exp_month': expMonth,
        'exp_year': expYear,
        'is_default': 0,
      });
      if (makeDefault || isFirst) await _setDefault(txn, 'cards', userId, rowId);
      return rowId;
    });
    _selectedCardId = savedId;
    await _load(userId);
    return _cards.firstWhere((c) => c.id == savedId);
  }

  Future<void> setDefaultCard(SavedCard card) async {
    final userId = _requireUser();
    final db = await _appDb.database;
    await db.transaction((txn) => _setDefault(txn, 'cards', userId, card.id!));
    await _load(userId);
  }

  Future<void> deleteCard(SavedCard card) async {
    final userId = _requireUser();
    final db = await _appDb.database;
    await db.transaction((txn) async {
      await txn.delete('cards', where: 'id = ? AND user_id = ?', whereArgs: [card.id, userId]);
      await _ensureDefault(txn, 'cards', userId);
    });
    await _load(userId);
  }

  // ---- startup, loading and helpers ---------------------------------------

  /// Call once at startup, after `authController.init()`.
  Future<void> init() {
    _onAuthChanged();
    return _loading;
  }

  void _onAuthChanged() {
    final id = _auth.user?.id;
    if (id == _userId) return;
    _userId = id;
    _addresses = [];
    _cards = [];
    _selectedAddressId = _selectedCardId = null;
    notifyListeners();
    if (id != null) {
      _loading = _loading.then((_) => _load(id)).catchError((Object error) {
        debugPrint('WalletController database error: $error');
      });
    }
  }

  String _requireUser() {
    final id = _userId;
    if (id == null) throw StateError('Sign in first');
    return id;
  }

  Future<void> _load(String id) async {
    final db = await _appDb.database;
    // Default first, then in the order they were added.
    final addressRows = await db.query('addresses', where: 'user_id = ?', whereArgs: [id], orderBy: 'is_default DESC, id');
    final cardRows = await db.query('cards', where: 'user_id = ?', whereArgs: [id], orderBy: 'is_default DESC, id');
    if (_userId != id) return; // the user changed while we were reading
    _addresses = [
      for (final row in addressRows)
        Address(
          id: row['id'] as int,
          name: row['name'] as String,
          line: row['line'] as String,
          label: row['label'] as String,
          isDefault: row['is_default'] == 1,
        ),
    ];
    _cards = [
      for (final row in cardRows)
        SavedCard(
          id: row['id'] as int,
          holder: row['holder'] as String,
          brand: row['brand'] as String,
          last4: row['last4'] as String,
          expMonth: row['exp_month'] as int,
          expYear: row['exp_year'] as int,
          isDefault: row['is_default'] == 1,
        ),
    ];
    notifyListeners();
  }

  // [table] is always one of our own constant table names, never user input.
  static Future<int> _count(DatabaseExecutor db, String table, String userId, {bool onlyDefault = false}) async {
    final where = onlyDefault ? 'user_id = ? AND is_default = 1' : 'user_id = ?';
    final rows = await db.rawQuery('SELECT COUNT(*) FROM $table WHERE $where', [userId]);
    return Sqflite.firstIntValue(rows) ?? 0;
  }

  static Future<void> _setDefault(DatabaseExecutor db, String table, String userId, int id) async {
    await db.update(table, {'is_default': 0}, where: 'user_id = ?', whereArgs: [userId]);
    await db.update(table, {'is_default': 1}, where: 'id = ?', whereArgs: [id]);
  }

  /// After a delete: if no default is left, the oldest remaining one becomes the default.
  static Future<void> _ensureDefault(DatabaseExecutor db, String table, String userId) async {
    if (await _count(db, table, userId, onlyDefault: true) > 0) return;
    final rows = await db.query(table, columns: ['id'], where: 'user_id = ?', whereArgs: [userId], orderBy: 'id', limit: 1);
    if (rows.isNotEmpty) await _setDefault(db, table, userId, rows.first['id'] as int);
  }
}

/// The one app-wide instance.
final walletController = WalletController(authController, appDatabase);
