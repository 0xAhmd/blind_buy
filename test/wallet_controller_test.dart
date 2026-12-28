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
  late AuthController auth;
  late WalletController wallet;

  setUp(() async {
    db = AppDatabase(path: inMemoryDatabasePath); // a fresh empty database per test
    auth = AuthController(LocalAuthRepository(db));
    wallet = WalletController(auth, db);
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await wallet.ready;
  });

  tearDown(() => db.close());

  Future<Address> addAddress(String line, {bool makeDefault = false}) =>
      wallet.saveAddress(name: 'Ahmed', line: line, label: 'Home', makeDefault: makeDefault);

  Future<SavedCard> addCard(String number, {bool makeDefault = false}) =>
      wallet.addCard(holder: 'Ahmed', number: number, expMonth: 9, expYear: 2030, makeDefault: makeDefault);

  group('addresses', () {
    test('the first address is the default, the next ones are not', () async {
      final first = await addAddress('14 Al Haram Street, Giza');
      final second = await addAddress('Smart Village, Bldg B2');
      expect(first.isDefault, isTrue);
      expect(second.isDefault, isFalse);
      expect(wallet.addresses.first.id, first.id); // default is listed first
    });

    test('a new address becomes the checkout choice', () async {
      await addAddress('14 Al Haram Street, Giza');
      final second = await addAddress('Smart Village, Bldg B2');
      expect(wallet.selectedAddress?.id, second.id);
    });

    test('set as default moves the default', () async {
      await addAddress('14 Al Haram Street, Giza');
      final second = await addAddress('Smart Village, Bldg B2');
      await wallet.setDefaultAddress(second);
      expect(wallet.addresses.where((a) => a.isDefault).single.id, second.id);
    });

    test('editing changes the text and keeps the default', () async {
      final first = await addAddress('14 Al Haram Street, Giza');
      await wallet.saveAddress(id: first.id, name: 'Ahmed E.', line: '1 Nile Corniche, Cairo', label: 'Work');
      final saved = wallet.addresses.single;
      expect(saved.line, '1 Nile Corniche, Cairo');
      expect(saved.label, 'Work');
      expect(saved.isDefault, isTrue);
    });

    test('deleting the default promotes the oldest remaining address', () async {
      final first = await addAddress('14 Al Haram Street, Giza');
      final second = await addAddress('Smart Village, Bldg B2');
      await addAddress('Third street, Alexandria');
      await wallet.deleteAddress(first);
      expect(wallet.addresses.length, 2);
      expect(wallet.addresses.where((a) => a.isDefault).single.id, second.id);
    });

    test('deleting the last address leaves none', () async {
      await wallet.deleteAddress(await addAddress('14 Al Haram Street, Giza'));
      expect(wallet.addresses, isEmpty);
      expect(wallet.selectedAddress, isNull);
    });
  });

  group('cards', () {
    test('only the brand and last 4 digits are stored', () async {
      final card = await addCard('4242 4242 4242 4242');
      expect(card.brand, 'Visa');
      expect(card.last4, '4242');
      final rows = await (await db.database).query('cards');
      expect(jsonEncode(rows).contains('4242424242424242'), isFalse);
      expect(rows.single.keys, isNot(contains('number')));
    });

    test('first card is the default; set default and delete work', () async {
      final visa = await addCard('4242 4242 4242 4242');
      final master = await addCard('5555 5555 5555 4444');
      expect(master.brand, 'Mastercard');
      expect(visa.isDefault, isTrue);
      await wallet.setDefaultCard(master);
      expect(wallet.cards.first.id, master.id);
      await wallet.deleteCard(master);
      expect(wallet.cards.single.id, visa.id);
      expect(wallet.cards.single.isDefault, isTrue);
    });
  });

  test('each user has their own wallet, and it survives a restart', () async {
    await addAddress('14 Al Haram Street, Giza');
    await addCard('4242 4242 4242 4242');

    final auth2 = AuthController(LocalAuthRepository(db));
    final wallet2 = WalletController(auth2, db);
    await auth2.init(); // restores Ahmed's session
    await wallet2.init();
    await wallet2.ready;
    expect(wallet2.addresses.length, 1);
    expect(wallet2.cards.length, 1);

    await auth2.signOut();
    expect(wallet2.addresses, isEmpty);
    await auth2.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');
    await wallet2.ready;
    expect(wallet2.addresses, isEmpty);
    expect(wallet2.cards, isEmpty);
  });

  group('validators', () {
    test('card number: Luhn check and length', () {
      expect(validateCardNumber('4242 4242 4242 4242'), isNull);
      expect(validateCardNumber('4242 4242 4242 4243'), isNotNull); // fails Luhn
      expect(validateCardNumber('1234'), isNotNull);
      expect(validateCardNumber(''), isNotNull);
    });

    test('card brand from the first digits', () {
      expect(cardBrand('4111111111111111'), 'Visa');
      expect(cardBrand('5555555555554444'), 'Mastercard');
      expect(cardBrand('2223003122003222'), 'Mastercard');
      expect(cardBrand('378282246310005'), 'Amex');
      expect(cardBrand('6011111111111117'), 'Card');
    });

    test('expiry: format and not in the past', () {
      final now = DateTime(2026, 12, 25);
      final expiry = parseExpiry('9/27')!;
      expect(expiry.month, 9);
      expect(expiry.year, 2027);
      expect(parseExpiry('13/27'), isNull);
      expect(parseExpiry('0927'), isNull);
      expect(validateExpiry('12/26', now), isNull); // valid until the end of the month
      expect(validateExpiry('11/26', now), 'This card has expired');
      expect(validateExpiry('abc', now), isNotNull);
    });

    test('address line needs some detail', () {
      expect(validateAddressLine('Giza'), isNotNull);
      expect(validateAddressLine('14 Al Haram Street, Giza'), isNull);
    });
  });
}
