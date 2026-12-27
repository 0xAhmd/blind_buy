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
  late ShopController shop;
  late WalletController wallet;

  setUp(() async {
    db = AppDatabase(path: inMemoryDatabasePath); // a fresh empty database per test
    auth = AuthController(LocalAuthRepository(db));
    shop = ShopController(auth, db);
    wallet = WalletController(auth, db);
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await shop.ready;
    await wallet.ready;
    await addAddressAndCard();
  });

  tearDown(() => db.close());

  // Checkout needs an address and a card, so every test user gets one.
  Future<void> addAddressAndCard() async {
    await wallet.saveAddress(name: 'Ahmed', line: '14 Al Haram Street, Giza', label: 'Home');
    await wallet.addCard(holder: 'Ahmed', number: '4242 4242 4242 4242', expMonth: 9, expYear: 2030);
  }

  Future<Order> place() => shop.placeOrder(address: wallet.selectedAddress!, card: wallet.selectedCard!);

  test('adding the same product twice increases its quantity', () {
    shop.addToCart(oudWood, 2);
    shop.addToCart(oudWood);
    shop.addToCart(aventus);
    expect(shop.cart.length, 2);
    expect(shop.itemCount, 4);
    expect(shop.subtotal, oudWood.price * 3 + aventus.price);
  });

  test('remove and clear', () {
    shop.addToCart(oudWood);
    shop.addToCart(aventus);
    shop.removeFromCart(oudWood);
    expect(shop.cart.single.product, aventus);
    shop.clearCart();
    expect(shop.cart, isEmpty);
  });

  test('wishlist toggles', () {
    shop.toggleWish(aventus);
    expect(shop.isWished(aventus), isTrue);
    shop.toggleWish(aventus);
    expect(shop.isWished(aventus), isFalse);
  });

  test('cart and wishlist come back after a restart', () async {
    shop.addToCart(oudWood, 2);
    shop.toggleWish(aventus);
    await shop.ready;

    // "Restart": new controllers over the same database.
    final auth2 = AuthController(LocalAuthRepository(db));
    final shop2 = ShopController(auth2, db);
    await auth2.init();
    await shop2.init();
    expect(shop2.itemCount, 2);
    expect(shop2.isWished(aventus), isTrue);
  });

  test('each user has their own cart, and sign out empties it', () async {
    shop.addToCart(oudWood);
    await shop.ready;
    await auth.signOut();
    expect(shop.cart, isEmpty);

    await auth.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');
    await shop.ready;
    expect(shop.cart, isEmpty);

    await auth.signIn(email: 'a@mail.com', password: 'secret1');
    await shop.ready;
    expect(shop.itemCount, 1);
  });

  group('orders', () {
    Future<Order> placeSample() async {
      shop.addToCart(oudWood, 2);
      shop.addToCart(aventus);
      shop.deliveryIndex = 1; // express delivery costs 10
      return place();
    }

    test('placing an order saves it and empties the cart', () async {
      final order = await placeSample();
      expect(order.number, 'BB-1001');
      expect(order.itemCount, 3);
      expect(order.subtotal, oudWood.price * 2 + aventus.price);
      expect(order.shipping, 10);
      expect(order.total, OrderTotals(order.subtotal, shipping: 10).total);
      expect(shop.cart, isEmpty);
      expect(shop.orders.single.id, order.id);
    });

    test('orders come back after a restart, newest first', () async {
      await placeSample();
      shop.addToCart(hawasIce);
      final second = await place();
      await shop.ready;

      final auth2 = AuthController(LocalAuthRepository(db));
      final shop2 = ShopController(auth2, db);
      await auth2.init();
      await shop2.init();
      expect(shop2.orders.map((o) => o.id), [second.id, second.id - 1]);
      expect(shop2.orders.first.items.single.product, hawasIce);
      expect(shop2.orders.last.address.line, '14 Al Haram Street, Giza');
      expect(shop2.cart, isEmpty);
    });

    test('each user only sees their own orders', () async {
      await placeSample();
      await auth.signOut();
      expect(shop.orders, isEmpty);
      await auth.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');
      await shop.ready;
      await wallet.ready;
      expect(shop.orders, isEmpty);
      await addAddressAndCard(); // Sara has her own wallet
      shop.addToCart(aventus);
      final order = await place();
      expect(order.number, 'BB-1002'); // numbers keep counting across users
    });

    test('placing an empty cart is an error', () {
      expect(() => place(), throwsStateError);
    });

    test('status and history advance with time', () async {
      final order = await placeSample();
      OrderStatus at(int minutes) => order.statusAt(order.placedAt.add(Duration(minutes: minutes)));
      expect(at(0), OrderStatus.placed);
      expect(at(2), OrderStatus.confirmed);
      expect(at(4), OrderStatus.shipped);
      expect(at(7), OrderStatus.delivered);

      final now = order.placedAt.add(const Duration(minutes: 4));
      final events = order.timeline(now);
      expect(events.map((e) => e.title), ['Package Shipped', 'Order Confirmed', 'Order Placed']);
    });
  });

  test('clear wishlist and clear orders', () async {
    shop.toggleWish(aventus);
    shop.clearWishlist();
    expect(shop.wishlist, isEmpty);

    shop.addToCart(oudWood);
    await place();
    expect(shop.orders.length, 1);
    await shop.clearOrders();
    expect(shop.orders, isEmpty);
    expect(await (await db.database).query('order_items'), isEmpty); // items go with their order
  });
}
