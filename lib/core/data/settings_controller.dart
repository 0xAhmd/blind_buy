import 'package:sqflite/sqflite.dart';

import 'app_database.dart';
import 'auth_controller.dart';
import 'user_data_controller.dart';

/// App settings of the signed-in user, saved in the local database.
class SettingsController extends UserDataController {
  SettingsController(super.auth, super.appDb);

  bool _push = true;

  bool get pushNotifications => _push;

  void setPushNotifications(bool value) {
    _push = value;
    notifyListeners();
    final id = userId;
    if (id == null) return;
    enqueue(() async {
      await (await appDb.database).insert(
        'app_meta',
        {'key': _key(id), 'value': value ? '1' : '0'},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  String _key(String id) => 'pref_push_$id';

  @override
  void clearData() => _push = true; // the default

  @override
  Future<void> loadData(String id) async {
    final rows = await (await appDb.database).query('app_meta', where: 'key = ?', whereArgs: [_key(id)], limit: 1);
    if (userId != id || rows.isEmpty) return;
    _push = rows.first['value'] == '1';
    notifyListeners();
  }
}

/// The one app-wide instance.
final settingsController = SettingsController(authController, appDatabase);
