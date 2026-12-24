import 'package:blind_buy/core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LocalAuthRepository repo;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repo = LocalAuthRepository();
  });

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
    final raw = (await SharedPreferences.getInstance()).getString('auth_users')!;
    expect(raw.contains('secret1'), isFalse);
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
}
