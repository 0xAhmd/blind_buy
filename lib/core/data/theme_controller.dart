import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

import 'app_database.dart';

/// Remembers if the app is in dark or light mode (one choice for the device).
class ThemeController extends ChangeNotifier {
  ThemeController(this._appDb);

  final AppDatabase _appDb;
  static const _key = 'dark_mode';

  bool _isDark = true; // the app was designed dark first
  bool get isDark => _isDark;

  /// Call once at startup to load the saved choice.
  Future<void> init() async {
    final db = await _appDb.database;
    final rows = await db.query('app_meta', where: 'key = ?', whereArgs: [_key], limit: 1);
    if (rows.isNotEmpty) _isDark = rows.first['value'] == '1';
  }

  Future<void> setDark(bool value) async {
    _isDark = value;
    notifyListeners(); // the whole app switches right away
    final db = await _appDb.database;
    await db.insert(
      'app_meta',
      {'key': _key, 'value': value ? '1' : '0'},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}

/// The one app-wide instance.
final themeController = ThemeController(appDatabase);
