import 'dart:convert';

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
  late LocalAuthRepository repo;

  setUp(() {
    db = AppDatabase(path: inMemoryDatabasePath); // a fresh empty database per test
    repo = LocalAuthRepository(db);
  });

  tearDown(() => db.close());

  Future<AppUser> register() => repo.signUp(name: 'Ahmed Emad', email: 'Ahmed@Mail.com', password: 'secret1');

  test('sign up then sign in with the same email, ignoring case', () async {
    await register();
    final user = await repo.signIn(email: ' ahmed@mail.com ', password: 'secret1');
    expect(user.name, 'Ahmed Emad');
    expect(user.handle, '@ahmed');
  });

  test('duplicate email is rejected', () async {
    await register();
    expect(register(), throwsA(isA<AuthException>()));
  });

  test('wrong password and unknown email are rejected', () async {
    await register();
    expect(repo.signIn(email: 'ahmed@mail.com', password: 'nope'), throwsA(isA<AuthException>()));
    expect(repo.signIn(email: 'x@mail.com', password: 'secret1'), throwsA(isA<AuthException>()));
  });

  test('password is not stored in plain text', () async {
    await register();
    final rows = await (await db.database).query('users');
    expect(jsonEncode(rows).contains('secret1'), isFalse);
  });

  test('session is restored only when remember is on', () async {
    await register();
    await repo.signIn(email: 'ahmed@mail.com', password: 'secret1', remember: false);
    expect(await repo.restoreSession(), isNull);
    await repo.signIn(email: 'ahmed@mail.com', password: 'secret1');
    expect((await repo.restoreSession())?.email, 'ahmed@mail.com');
    await repo.signOut();
    expect(await repo.restoreSession(), isNull);
  });

  test('password reset flow with the code', () async {
    await register();
    final code = await repo.requestPasswordReset('ahmed@mail.com');
    expect(repo.verifyResetCode(email: 'ahmed@mail.com', code: '00000'), throwsA(isA<AuthException>()));
    await repo.resetPassword(email: 'ahmed@mail.com', code: code, newPassword: 'newpass1');
    expect(repo.signIn(email: 'ahmed@mail.com', password: 'secret1'), throwsA(isA<AuthException>()));
    final user = await repo.signIn(email: 'ahmed@mail.com', password: 'newpass1');
    expect(user.email, 'ahmed@mail.com');
  });

  group('account management', () {
    test('update profile changes name and email, and rejects an email already taken', () async {
      final user = await register();
      await repo.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');

      final updated = await repo.updateProfile(userId: user.id, name: 'Ahmed H.', email: ' New@Mail.com ');
      expect(updated.name, 'Ahmed H.');
      expect(updated.email, 'new@mail.com');
      expect((await repo.signIn(email: 'new@mail.com', password: 'secret1')).id, user.id);

      expect(
        repo.updateProfile(userId: user.id, name: 'Ahmed', email: 's@mail.com'),
        throwsA(isA<AuthException>()),
      );
      // Saving your own email again is fine.
      await repo.updateProfile(userId: user.id, name: 'Ahmed', email: 'new@mail.com');
    });

    test('change password needs the current password', () async {
      final user = await register();
      expect(
        repo.changePassword(userId: user.id, currentPassword: 'wrong', newPassword: 'newpass1'),
        throwsA(isA<AuthException>()),
      );
      await repo.changePassword(userId: user.id, currentPassword: 'secret1', newPassword: 'newpass1');
      expect(repo.signIn(email: 'ahmed@mail.com', password: 'secret1'), throwsA(isA<AuthException>()));
      expect((await repo.signIn(email: 'ahmed@mail.com', password: 'newpass1')).id, user.id);
    });

    test('delete account needs the password and removes the user and their data', () async {
      final user = await register();
      final database = await db.database;
      await database.insert('cart_items', {'user_id': user.id, 'product_key': 'x', 'quantity': 1, 'position': 0});

      expect(repo.deleteAccount(userId: user.id, password: 'wrong'), throwsA(isA<AuthException>()));
      expect(await database.query('users'), isNotEmpty);

      await repo.deleteAccount(userId: user.id, password: 'secret1');
      expect(await database.query('users'), isEmpty);
      expect(await database.query('cart_items'), isEmpty); // removed together with the user
      expect(await repo.restoreSession(), isNull);
      expect(repo.signIn(email: 'ahmed@mail.com', password: 'secret1'), throwsA(isA<AuthException>()));
    });
  });
}
