import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Orders',
      trailing: HeaderAction('Filter', onTap: () => showSnack(context, 'Filter orders')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (_, i) => _OrderCard(order: orders[i]),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final Order order;

  static const _gap = Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider());

  @override
  Widget build(BuildContext context) {
    final product = order.product;
    final itemLabel = '${order.quantity} ${order.quantity == 1 ? 'Item' : 'Items'}';
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order #${order.id}', style: AppText.sans(14, weight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(order.date, style: AppText.caption),
                  ],
                ),
              ),
              StatusChip(order.statusLabel),
            ],
          ),
          _gap,
          Row(
            children: [
              ProductImage(product: product, size: 79, radius: 16),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.brand, style: AppText.brand),
                    const SizedBox(height: 2),
                    Text(product.name, style: AppText.productName, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(product.priceLabel, style: AppText.price),
                        Text(itemLabel, style: AppText.caption),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          _gap,
          OrderTracker(step: order.step),
          _gap,
          InkWell(
            onTap: () => Navigator.pushNamed(context, Routes.trackOrder),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Track Parcel', style: AppText.sans(14, weight: FontWeight.w500)),
                const Icon(Icons.arrow_forward, size: 20),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: Text('\$${order.total.toStringAsFixed(0)}', style: AppText.serif(24, weight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
