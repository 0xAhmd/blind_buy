import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds whenever the shared cart changes (remove, clear, add elsewhere).
    return ListenableBuilder(
      listenable: cartController,
      builder: (context, _) {
        final lines = cartController.cart;
        final totals = OrderTotals(cartController.subtotal);
        return PageScaffold(
          title: 'My Cart',
          trailing: lines.isEmpty ? null : HeaderAction('Clear all', onTap: cartController.clearCart),
          bottom: lines.isEmpty
              ? null
              : PrimaryButton(
                  label: 'Proceed to Checkout',
                  height: 44,
                  onPressed: () => Navigator.pushNamed(context, Routes.checkoutAddress),
                ),
          body: lines.isEmpty
              ? Center(child: Text('Your cart is empty', style: AppText.sans(16, color: context.colors.textMuted)))
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  children: [
                    Text('${cartController.itemCount} Items', style: AppText.sectionTitle),
                    const SizedBox(height: 16),
                    for (final line in lines)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _CartItem(line: line, onRemove: () => cartController.removeFromCart(line.product)),
                      ),
                    const SizedBox(height: 8),
                    const SectionTitle('Order Summary'),
                    const SizedBox(height: 16),
                    OrderSummaryCard(totals: totals, itemCount: cartController.itemCount),
                  ],
                ),
        );
      },
    );
  }
}

class _CartItem extends StatelessWidget {
  const _CartItem({required this.line, required this.onRemove});

  final CartLine line;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final product = line.product;
    return SurfaceCard(
      radius: 20,
      onTap: () => Navigator.pushNamed(context, Routes.product, arguments: product),
      child: Row(
        children: [
          ProductImage(product: product, size: 79, radius: 16),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(product.brand, style: AppText.brand(context), maxLines: 1, overflow: TextOverflow.ellipsis)),
                    GestureDetector(onTap: onRemove, child: const Icon(Icons.cancel_outlined, size: 24)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(product.name, style: AppText.productName, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(product.priceLabel, style: AppText.price),
                    Text(line.quantity == 1 ? '1 Item' : '${line.quantity} Items', style: AppText.caption(context)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
