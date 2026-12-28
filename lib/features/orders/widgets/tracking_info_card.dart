import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';
import 'key_value_row.dart';

/// Tracking number, status and delivery details of an order.
class TrackingInfoCard extends StatelessWidget {
  const TrackingInfoCard({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final delivered = order.status == OrderStatus.delivered;
    final now = DateTime.now();
    return SurfaceCard(
      child: Column(
        children: [
          Text(order.trackingNumber, style: AppText.sans(18, weight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Blind Buy Express', style: AppText.caption(context)),
          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider()),
          if (delivered)
            KeyValueRow('Delivered', formatDateTime(order.stepTime(OrderStatus.delivered), now))
          else
            KeyValueRow('Estimated Delivery', formatDate(order.estimatedDelivery)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(
              children: [
                Text('Current Status', style: AppText.sans(14)),
                const Spacer(),
                StatusChip(order.statusLabel),
              ],
            ),
          ),
          KeyValueRow('Order', '#${order.number}'),
          KeyValueRow('Order Date', formatDate(order.placedAt)),
          KeyValueRow('Service Type', order.deliveryTitle),
          KeyValueRow('Items', '${order.itemCount}'),
          const KeyValueRow('Shipping from', 'Cairo, Egypt'),
          KeyValueRow('Delivery Address', order.address.line),
        ],
      ),
    );
  }
}
