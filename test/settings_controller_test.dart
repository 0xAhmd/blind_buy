import 'package:blind_buy/core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi; // run SQLite on the computer
  });

  late AppDatabase db;
  late AuthController auth;
  late SettingsController settings;

  setUp(() async {
    db = AppDatabase(path: inMemoryDatabasePath); // a fresh empty database per test
    auth = AuthController(LocalAuthRepository(db));
    settings = SettingsController(auth, db);
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await settings.ready;
  });

  tearDown(() => db.close());

  test('push notifications are on by default', () {
    expect(settings.pushNotifications, isTrue);
  });

  test('the choice is saved and survives a restart', () async {
    settings.setPushNotifications(false);
    await settings.ready;

    final auth2 = AuthController(LocalAuthRepository(db));
    final settings2 = SettingsController(auth2, db);
    await auth2.init();
    await settings2.init();
    expect(settings2.pushNotifications, isFalse);
  });

  test('each user has their own setting, and deleting the account removes it', () async {
    settings.setPushNotifications(false);
    await settings.ready;

    await auth.signOut();
    expect(settings.pushNotifications, isTrue); // back to the default
    await auth.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');
    await settings.ready;
    expect(settings.pushNotifications, isTrue);
    settings.setPushNotifications(false); // Sara saves a setting too
    await settings.ready;

    await auth.deleteAccount('secret1');
    final rows = await (await db.database).query('app_meta', where: "key LIKE 'pref_push_%'");
    expect(rows.length, 1); // only Ahmed's row is left; Sara's was removed with her account
  });
}
