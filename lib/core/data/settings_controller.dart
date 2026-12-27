import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

import 'app_database.dart';
import 'auth_controller.dart';

/// App settings of the signed-in user, saved in the local database.
class SettingsController extends ChangeNotifier {
  SettingsController(this._auth, this._appDb) {
    _auth.addListener(_onAuthChanged);
  }

  final AuthController _auth;
  final AppDatabase _appDb;
  String? _userId;
  bool _push = true;

  Future<void> _pending = Future.value();

  /// Completes when every load and save started so far has finished.
  Future<void> get ready => _pending;

  bool get pushNotifications => _push;

  void setPushNotifications(bool value) {
    _push = value;
    notifyListeners();
    final id = _userId;
    if (id == null) return;
    _enqueue(() async {
      await (await _appDb.database).insert(
        'app_meta',
        {'key': _key(id), 'value': value ? '1' : '0'},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  /// Call once at startup, after `authController.init()`.
  Future<void> init() {
    _onAuthChanged();
    return _pending;
  }

  String _key(String id) => 'pref_push_$id';

  void _onAuthChanged() {
    final id = _auth.user?.id;
    if (id == _userId) return;
    _userId = id;
    _push = true; // the default
    notifyListeners();
    if (id != null) _enqueue(() => _read(id));
  }

  void _enqueue(Future<void> Function() job) {
    _pending = _pending.then((_) => job()).catchError((Object error) {
      debugPrint('SettingsController database error: $error');
    });
  }

  Future<void> _read(String id) async {
    final rows = await (await _appDb.database).query('app_meta', where: 'key = ?', whereArgs: [_key(id)], limit: 1);
    if (_userId != id || rows.isEmpty) return;
    _push = rows.first['value'] == '1';
    notifyListeners();
  }
}

/// The one app-wide instance.
final settingsController = SettingsController(authController, appDatabase);
