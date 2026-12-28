import 'package:flutter/material.dart';

/// Simple UI models. No backend yet, so these only carry what the screens show.
/// A perfume sold in the shop.
class Product {
  const Product({
    required this.brand,
    required this.name,
    required this.tint,
    this.image,
    this.hero,
    this.price = 370,
    this.size = '50ml',
  });

  final String brand;
  final String name;
  final Color tint; // placeholder color when [image] is null
  final String? image; // square thumbnail asset
  final String? hero; // wide header asset for the product page
  final double price;
  final String size;

  String get priceLabel => '\$${price.toStringAsFixed(0)} · $size';
}

/// How strong one scent family is in a perfume.
class Accord {
  const Accord(this.name, this.value);

  final String name;
  final double value; // 0..1
}
