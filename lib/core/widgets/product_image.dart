import 'package:flutter/material.dart';

import '../data/models.dart';
import 'perfume_icon.dart';

/// Product picture. Uses `product.image` when there is one, otherwise a tinted
/// gradient with a bottle icon. With no [size] it fills the available width as a square.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, this.size, this.radius = 20});

  final Product product;
  final double? size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final path = product.image;
    final picture = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: path == null
          ? _Placeholder(tint: product.tint)
          : Image.asset(path, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
    );
    if (size != null) return SizedBox(width: size, height: size, child: picture);
    return AspectRatio(aspectRatio: 1, child: picture);
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.tint});

  final Color tint;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [tint, Color.lerp(tint, Colors.black, 0.65)!],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, c) => Center(
          child: PerfumeIcon(size: c.biggest.shortestSide * 0.5, color: Colors.white70),
        ),
      ),
    );
  }
}
