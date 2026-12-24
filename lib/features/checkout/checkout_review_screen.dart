import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Checkout step 3: review everything and place the order.
class CheckoutReviewScreen extends StatelessWidget {
  const CheckoutReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lines = shopController.cart;
    final address = addresses[shopController.addressIndex];
    final delivery = deliveryOptions[shopController.deliveryIndex];
    final card = savedCards[shopController.cardIndex];
    final totals = OrderTotals(shopController.subtotal, shipping: shopController.shipping);
    return PageScaffold(
      title: 'Review Order',
      bottom: PrimaryButton(
        label: 'Place Order ${money(totals.total)}',
        onPressed: lines.isEmpty
            ? null
            : () {
                shopController.clearCart();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.orderConfirmed,
                  ModalRoute.withName(Routes.main),
                );
              },
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const CheckoutStepper(current: 2),
          const SizedBox(height: 24),
          SectionTitle('Items (${shopController.itemCount})'),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Column(
              children: [
                for (var i = 0; i < lines.length; i++) ...[
                  _ReviewItem(line: lines[i]),
                  if (i < lines.length - 1) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Column(
              children: [
                _InfoRow(label: 'Ship to', value: address.line),
                const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                _InfoRow(label: 'Delivery', value: '${delivery.$1} · ${delivery.$3} · ${delivery.$2}'),
                const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                _InfoRow(label: 'Payment', value: card.title),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OrderSummaryCard(totals: totals, itemCount: shopController.itemCount),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final product = line.product;
    return Row(
      children: [
        ProductImage(product: product, size: 79, radius: 16),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.brand, style: AppText.brand, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text(product.name, style: AppText.sans(15, weight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text('${line.quantity} × ${product.size}', style: AppText.caption),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text('\$${line.total.toStringAsFixed(0)}', style: AppText.serif(22, weight: FontWeight.w600)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: AppText.sans(14, weight: FontWeight.w500)),
        const SizedBox(width: 16),
        Expanded(child: Text(value, textAlign: TextAlign.right, style: AppText.caption)),
      ],
    );
  }
}
