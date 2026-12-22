import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Checkout step 3: review everything and place the order.
/// Presentation only: it shows the mock cart and the default address/delivery/card.
class CheckoutReviewScreen extends StatelessWidget {
  const CheckoutReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totals = OrderTotals(cartItems.fold<double>(0, (sum, p) => sum + p.price));
    return PageScaffold(
      title: 'Review Order',
      bottom: PrimaryButton(
        label: 'Place Order ${money(totals.total)}',
        onPressed: () => Navigator.pushNamedAndRemoveUntil(
          context,
          Routes.orderConfirmed,
          ModalRoute.withName(Routes.main),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const CheckoutStepper(current: 2),
          const SizedBox(height: 24),
          SectionTitle('Items (${cartItems.length})'),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Column(
              children: [
                for (var i = 0; i < cartItems.length; i++) ...[
                  _ReviewItem(product: cartItems[i]),
                  if (i < cartItems.length - 1) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SurfaceCard(
            child: Column(
              children: [
                _InfoRow(label: 'Ship to', value: '14 Al Haram St, Apt 6B'),
                Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                _InfoRow(label: 'Delivery', value: 'Standard · Free · 3–5 days'),
                Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                _InfoRow(label: 'Payment', value: 'Visa •••• 2345'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OrderSummaryCard(totals: totals, itemCount: cartItems.length),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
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
              Text('1 Item · ${product.size}', style: AppText.caption),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text('\$${product.price.toStringAsFixed(0)}', style: AppText.serif(22, weight: FontWeight.w600)),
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
