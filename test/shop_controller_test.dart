import 'package:blind_buy/core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AuthController auth;
  late ShopController shop;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    auth = AuthController(LocalAuthRepository());
    shop = ShopController(auth);
    await auth.signUp(name: 'Ahmed', email: 'a@mail.com', password: 'secret1');
    await shop.ready;
  });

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

    // "Restart": new controllers over the same saved data.
    final auth2 = AuthController(LocalAuthRepository());
    final shop2 = ShopController(auth2);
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
}
