import 'package:sqflite/sqflite.dart';

/// The app's local SQLite database. One file on the device, opened on first use.
///
/// To change the schema later: raise [_version] and add an `if (from < N)` block
/// in [_migrate]. Users who already have the app get only the new steps.
class AppDatabase {
  /// [path] is only for tests (pass `inMemoryDatabasePath`). The app uses the default file.
  AppDatabase({this.path});

  final String? path;

  static const _version = 3;

  Future<Database>? _opening;

  Future<Database> get database => _opening ??= _open();

  Future<Database> _open() async {
    final location = path ?? '${await getDatabasesPath()}/blind_buy.db';
    return openDatabase(
      location,
      version: _version,
      // An in-memory database must not be shared between instances (tests).
      singleInstance: location != inMemoryDatabasePath,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) => _migrate(db, 0, version),
      onUpgrade: _migrate,
    );
  }

  static Future<void> _migrate(Database db, int from, int to) async {
    if (from < 1) {
      await db.execute('''
        CREATE TABLE users (
          id TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          email TEXT NOT NULL UNIQUE,
          salt TEXT NOT NULL,
          hash TEXT NOT NULL,
          created_at INTEGER NOT NULL
        )''');
      // Small key/value table: the signed-in user id lives here.
      await db.execute('CREATE TABLE app_meta (key TEXT PRIMARY KEY, value TEXT NOT NULL)');
      await db.execute('''
        CREATE TABLE cart_items (
          user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
          product_key TEXT NOT NULL,
          quantity INTEGER NOT NULL,
          position INTEGER NOT NULL,
          PRIMARY KEY (user_id, product_key)
        )''');
      await db.execute('''
        CREATE TABLE wishlist (
          user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
          product_key TEXT NOT NULL,
          position INTEGER NOT NULL,
          PRIMARY KEY (user_id, product_key)
        )''');
    }
    if (from < 2) {
      // An order keeps a copy of the address and prices from the moment it was placed.
      await db.execute('''
        CREATE TABLE orders (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
          placed_at INTEGER NOT NULL,
          address_name TEXT NOT NULL,
          address_line TEXT NOT NULL,
          address_label TEXT NOT NULL,
          delivery_title TEXT NOT NULL,
          eta_days INTEGER NOT NULL,
          payment_title TEXT NOT NULL,
          subtotal REAL NOT NULL,
          shipping REAL NOT NULL
        )''');
      await db.execute('''
        CREATE TABLE order_items (
          order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
          product_key TEXT NOT NULL,
          quantity INTEGER NOT NULL,
          unit_price REAL NOT NULL,
          position INTEGER NOT NULL,
          PRIMARY KEY (order_id, product_key)
        )''');
    }
    if (from < 3) {
      await db.execute('''
        CREATE TABLE addresses (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
          label TEXT NOT NULL,
          name TEXT NOT NULL,
          line TEXT NOT NULL,
          is_default INTEGER NOT NULL DEFAULT 0
        )''');
      // Only the last 4 digits are kept. The full number and the CVV are never stored.
      await db.execute('''
        CREATE TABLE cards (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
          holder TEXT NOT NULL,
          brand TEXT NOT NULL,
          last4 TEXT NOT NULL,
          exp_month INTEGER NOT NULL,
          exp_year INTEGER NOT NULL,
          is_default INTEGER NOT NULL DEFAULT 0
        )''');
    }
  }

  Future<void> close() async {
    final opening = _opening;
    _opening = null;
    if (opening != null) await (await opening).close();
  }
}

/// The one app-wide database.
final appDatabase = AppDatabase();
