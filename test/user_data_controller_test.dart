import 'package:blind_buy/core/core.dart';
import 'package:blind_buy/core/data/user_data_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// The smallest possible controller: it only records what the base class does.
class _SpyController extends UserDataController {
  _SpyController(super.auth, super.appDb);

  final events = <String>[];

  @override
  void clearData() => events.add('clear');

  @override
  Future<void> loadData(String userId) async => events.add('load');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi; // run SQLite on the computer
  });

  late AppDatabase db;
  late AuthController auth;
  late _SpyController spy;

  setUp(() {
    db = AppDatabase(path: inMemoryDatabasePath);
    auth = AuthController(LocalAuthRepository(db));
    spy = _SpyController(auth, db);
  });

  tearDown(() => db.close());

  test('signing in clears the old data and loads the new user', () async {
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await spy.ready;

    expect(spy.userId, auth.user!.id);
    expect(spy.events, ['clear', 'load']);
  });

  test('signing out clears the data and loads nothing', () async {
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await spy.ready;
    spy.events.clear();

    await auth.signOut();
    await spy.ready;

    expect(spy.userId, isNull);
    expect(spy.events, ['clear']);
  });

  test('jobs run one after another, in the order they were added', () async {
    final order = <int>[];
    spy.enqueue(() async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      order.add(1);
    });
    spy.enqueue(() async => order.add(2));

    await spy.ready;
    expect(order, [1, 2]);
  });

  test('a failed job reaches the caller but does not stop the next job', () async {
    final failing = spy.enqueue<void>(() async => throw StateError('boom'));
    final next = spy.enqueue(() async => 'still works');

    await expectLater(failing, throwsStateError);
    expect(await next, 'still works');
  });
}
