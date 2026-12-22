import 'package:flutter/material.dart';

/// Line-art perfume bottle (splash logo and image placeholders).
class PerfumeIcon extends StatelessWidget {
  const PerfumeIcon({super.key, this.size = 100, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final stroke = size * 0.045;
    BoxDecoration outline(double radius) => BoxDecoration(
          border: Border.all(color: color, width: stroke),
          borderRadius: BorderRadius.circular(radius),
        );

    return SizedBox(
      width: size,
      height: size,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: size * 0.52, height: size * 0.2, decoration: outline(size * 0.02)),
          Container(
            width: size * 0.2,
            height: size * 0.12,
            decoration: BoxDecoration(
              border: Border.symmetric(vertical: BorderSide(color: color, width: stroke)),
            ),
          ),
          Container(width: size * 0.76, height: size * 0.4, decoration: outline(size * 0.12)),
        ],
      ),
    );
  }
}
