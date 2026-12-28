import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Map picture with the route. Tap it to open the full-screen map.
/// It is a stand-in image; swap it for a real map widget later.
class TrackingMapPreview extends StatelessWidget {
  const TrackingMapPreview({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, Routes.map, arguments: order),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 220,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(AppAssets.map, fit: BoxFit.cover),
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xD9111111),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.open_in_full, size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
