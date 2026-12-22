import 'package:flutter/material.dart';

import 'perfume_icon.dart';

/// Placeholder product picture: a tinted gradient with a bottle icon.
/// Swap the body for `Image.asset(...)` once real images are added.
/// With no [size] it fills the available width as a square.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.tint, this.size, this.radius = 20});

  final Color tint;
  final double? size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final box = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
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
    if (size != null) return SizedBox(width: size, height: size, child: box);
    return AspectRatio(aspectRatio: 1, child: box);
  }
}
