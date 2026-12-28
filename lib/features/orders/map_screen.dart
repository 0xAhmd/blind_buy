import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Full-screen map for an order. Pinch to zoom and drag to move.
/// The picture is a stand-in; swap `Image.asset` for a real map widget later.
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments as Order;
    final latest = order.timeline(DateTime.now()).first;
    return PageScaffold(
      title: 'Package Location',
      body: Column(
        children: [
          Expanded(
            child: ClipRect(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: SizedBox.expand(child: Image.asset(AppAssets.map, fit: BoxFit.cover)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.local_shipping_outlined, color: AppColors.primary),
                      const SizedBox(width: 12),
                      Expanded(child: Text(latest.title, style: AppText.sans(16, weight: FontWeight.w600))),
                      StatusChip(order.statusLabel),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(latest.place, style: AppText.caption(context)),
                  const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.location_on_outlined, size: 18, color: context.colors.textSecondary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(order.address.line, style: AppText.caption(context))),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
