import 'package:blind_buy/core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// The three controllers of a freshly started app.
class _RestartedApp {
  _RestartedApp(this.cart, this.wishlist, this.orders);

  final CartController cart;
  final WishlistController wishlist;
  final OrdersController orders;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi; // run SQLite on the computer
  });

  late AppDatabase db;
  late AuthController auth;
  late CartController cart;
  late WishlistController wishlist;
  late OrdersController orders;
  late WalletController wallet;

  Future<void> waitForSaves() async {
    await cart.ready;
    await wishlist.ready;
    await orders.ready;
    await wallet.ready;
  }

  // Checkout needs an address and a card, so every test user gets one.
  Future<void> addAddressAndCard() async {
    await wallet.saveAddress(name: 'Ahmed', line: '14 Al Haram Street, Giza', label: 'Home');
    await wallet.addCard(holder: 'Ahmed', number: '4242 4242 4242 4242', expMonth: 9, expYear: 2030);
  }

  setUp(() async {
    db = AppDatabase(path: inMemoryDatabasePath); // a fresh empty database per test
    auth = AuthController(AuthRepository(db));
    cart = CartController(auth, db);
    wishlist = WishlistController(auth, db);
    orders = OrdersController(auth, db, cart);
    wallet = WalletController(auth, db);
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await waitForSaves();
    await addAddressAndCard();
  });

  tearDown(() async {
    await waitForSaves(); // a save must not run after the database is closed
    await db.close();
  });

  Future<Order> place() => orders.placeOrder(address: wallet.selectedAddress!, card: wallet.selectedCard!);

  // "Restart the app": new controllers over the same database.
  Future<_RestartedApp> restart() async {
    final auth2 = AuthController(AuthRepository(db));
    final cart2 = CartController(auth2, db);
    final wishlist2 = WishlistController(auth2, db);
    final orders2 = OrdersController(auth2, db, cart2);
    await auth2.init();
    await cart2.init();
    await wishlist2.init();
    await orders2.init();
    return _RestartedApp(cart2, wishlist2, orders2);
  }

  group('cart', () {
    test('adding the same product twice increases its quantity', () {
      cart.addToCart(oudWood, 2);
      cart.addToCart(oudWood);
      cart.addToCart(aventus);
      expect(cart.cart.length, 2);
      expect(cart.itemCount, 4);
      expect(cart.subtotal, oudWood.price * 3 + aventus.price);
    });

    test('remove and clear', () {
      cart.addToCart(oudWood);
      cart.addToCart(aventus);
      cart.removeFromCart(oudWood);
      expect(cart.cart.single.product, aventus);
      cart.clearCart();
      expect(cart.cart, isEmpty);
    });

    test('express delivery adds to the shipping cost', () {
      expect(cart.shipping, 0);
      cart.deliveryIndex = 1;
      expect(cart.shipping, 10);
    });

    test('the cart comes back after a restart', () async {
      cart.addToCart(oudWood, 2);
      await cart.ready;

      final app = await restart();
      expect(app.cart.itemCount, 2);
    });

    test('each user has their own cart, and sign out empties it', () async {
      cart.addToCart(oudWood);
      await cart.ready;
      await auth.signOut();
      expect(cart.cart, isEmpty);

      await auth.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');
      await cart.ready;
      expect(cart.cart, isEmpty);

      await auth.signIn(email: 'a@mail.com', password: 'secret1');
      await cart.ready;
      expect(cart.itemCount, 1);
    });
  });

  group('wishlist', () {
    test('toggles on and off', () {
      wishlist.toggleWish(aventus);
      expect(wishlist.isWished(aventus), isTrue);
      wishlist.toggleWish(aventus);
      expect(wishlist.isWished(aventus), isFalse);
    });

    test('comes back after a restart', () async {
      wishlist.toggleWish(aventus);
      await wishlist.ready;

      final app = await restart();
      expect(app.wishlist.isWished(aventus), isTrue);
    });

    test('clear wishlist', () {
      wishlist.toggleWish(aventus);
      wishlist.clearWishlist();
      expect(wishlist.wishlist, isEmpty);
    });
  });

  group('orders', () {
    Future<Order> placeSample() async {
      cart.addToCart(oudWood, 2);
      cart.addToCart(aventus);
      cart.deliveryIndex = 1; // express delivery costs 10
      return place();
    }

    test('placing an order saves it and empties the cart', () async {
      final order = await placeSample();
      expect(order.number, 'BB-1001');
      expect(order.itemCount, 3);
      expect(order.subtotal, oudWood.price * 2 + aventus.price);
      expect(order.shipping, 10);
      expect(order.total, OrderTotals(order.subtotal, shipping: 10).total);
      expect(cart.cart, isEmpty);
      expect(orders.orders.single.id, order.id);
    });

    test('orders come back after a restart, newest first', () async {
      await placeSample();
      cart.addToCart(hawasIce);
      final second = await place();
      await waitForSaves();

      final app = await restart();
      expect(app.orders.orders.map((o) => o.id), [second.id, second.id - 1]);
      expect(app.orders.orders.first.items.single.product, hawasIce);
      expect(app.orders.orders.last.address.line, '14 Al Haram Street, Giza');
      expect(app.cart.cart, isEmpty); // the saved cart was emptied too
    });

    test('each user only sees their own orders', () async {
      await placeSample();
      await auth.signOut();
      expect(orders.orders, isEmpty);
      await auth.signUp(name: 'Sara', email: 's@mail.com', password: 'secret1');
      await waitForSaves();
      expect(orders.orders, isEmpty);
      await addAddressAndCard(); // Sara has her own wallet
      cart.addToCart(aventus);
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

    test('clear orders also removes the order items', () async {
      cart.addToCart(oudWood);
      await place();
      expect(orders.orders.length, 1);
      await orders.clearOrders();
      expect(orders.orders, isEmpty);
      expect(await (await db.database).query('order_items'), isEmpty); // items go with their order
    });
  });
}
