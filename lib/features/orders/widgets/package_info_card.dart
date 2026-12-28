import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';
import 'key_value_row.dart';

/// The products, prices and payment of an order.
class PackageInfoCard extends StatelessWidget {
  const PackageInfoCard({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final totals = order.totals;
    return SurfaceCard(
      child: Column(
        children: [
          for (var i = 0; i < order.items.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Row(
              children: [
                ProductImage(product: order.items[i].product, size: 64, radius: 14),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.items[i].product.name, style: AppText.sans(15, weight: FontWeight.w500)),
                      const SizedBox(height: 2),
                      Text(order.items[i].product.brand, style: AppText.brand(context)),
                      const SizedBox(height: 6),
                      Text('${order.items[i].quantity} × ${money(order.items[i].unitPrice)}', style: AppText.price),
                    ],
                  ),
                ),
              ],
            ),
          ],
          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider()),
          KeyValueRow('Subtotal', money(totals.subtotal)),
          KeyValueRow('Promo BLINDBUY15', '−${money(totals.discount)}'),
          KeyValueRow('Shipping', totals.shipping == 0 ? 'FREE' : money(totals.shipping)),
          KeyValueRow('VAT (14%)', money(totals.vat)),
          KeyValueRow('Total', money(totals.total), bold: true),
          KeyValueRow('Paid with', order.paymentTitle),
        ],
      ),
    );
  }
}
