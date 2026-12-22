import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Local copy so items can be removed on this screen (no shared cart state yet).
  late final List<Product> _items = List.of(cartItems);

  @override
  Widget build(BuildContext context) {
    final totals = OrderTotals(_items.fold<double>(0, (sum, p) => sum + p.price));
    return PageScaffold(
      title: 'My Cart',
      trailing: _items.isEmpty ? null : HeaderAction('Clear all', onTap: () => setState(_items.clear)),
      bottom: _items.isEmpty
          ? null
          : PrimaryButton(
              label: 'Proceed to Checkout',
              height: 44,
              onPressed: () => Navigator.pushNamed(context, Routes.checkoutAddress),
            ),
      body: _items.isEmpty
          ? Center(child: Text('Your cart is empty', style: AppText.sans(16, color: AppColors.textMuted)))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                Text('${_items.length} Items', style: AppText.sectionTitle),
                const SizedBox(height: 16),
                for (final product in _items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _CartItem(product: product, onRemove: () => setState(() => _items.remove(product))),
                  ),
                const SizedBox(height: 8),
                const SectionTitle('Order Summary'),
                const SizedBox(height: 16),
                OrderSummaryCard(totals: totals, itemCount: _items.length),
              ],
            ),
    );
  }
}

class _CartItem extends StatelessWidget {
  const _CartItem({required this.product, required this.onRemove});

  final Product product;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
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
                    Expanded(child: Text(product.brand, style: AppText.brand, maxLines: 1, overflow: TextOverflow.ellipsis)),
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
                    Text('1 Item', style: AppText.caption),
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
