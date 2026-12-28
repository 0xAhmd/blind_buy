import 'mock_data.dart';
import 'models.dart';

/// The database only stores a product key. This file turns a product into its
/// key and a key back into the product.
String productKey(Product product) => '${product.brand}|${product.name}';

const _catalog = [
  bleuDeChanel,
  hawasIce,
  oudWood,
  hommeIntense,
  pacificChill,
  leBeauNarcisse,
  godOfFire,
  aventus,
  hommeCologne,
  sauvageElixir,
  missDior,
];

Product? productFromKey(String key) {
  for (final product in _catalog) {
    if (productKey(product) == key) return product;
  }
  return null;
}
