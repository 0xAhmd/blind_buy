import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

enum _Filter { all, active, delivered }

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  _Filter _filter = _Filter.all;

  static const _labels = {_Filter.all: 'All', _Filter.active: 'Active', _Filter.delivered: 'Delivered'};

  bool _matches(Order order) => switch (_filter) {
        _Filter.all => true,
        _Filter.active => order.status != OrderStatus.delivered,
        _Filter.delivered => order.status == OrderStatus.delivered,
      };

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Orders',
      trailing: HeaderAction(
        'Filter: ${_labels[_filter]}',
        onTap: () => setState(() => _filter = _Filter.values[(_filter.index + 1) % _Filter.values.length]),
      ),
      // Rebuilds when an order is placed, and every few seconds as statuses advance.
      body: ListenableBuilder(
        listenable: ordersController,
        builder: (context, _) => PeriodicRebuild(
          builder: (context) {
            final all = ordersController.orders;
            final shown = all.where(_matches).toList();
            if (all.isEmpty) return const _Empty();
            if (shown.isEmpty) {
              return Center(
                child: Text('No ${_labels[_filter]!.toLowerCase()} orders', style: AppText.sans(16, color: context.colors.textMuted)),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: shown.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (_, i) => _OrderCard(order: shown[i]),
            );
          },
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_shipping_outlined, size: 56, color: context.colors.textMuted),
            const SizedBox(height: 16),
            Text('No orders yet', style: AppText.sans(16, color: context.colors.textMuted)),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Browse the shop', height: 44, onPressed: () => Navigator.pushNamed(context, Routes.shop)),
          ],
        ),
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
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order #${order.number}', style: AppText.sans(14, weight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(formatDate(order.placedAt), style: AppText.caption(context)),
                  ],
                ),
              ),
              StatusChip(order.statusLabel),
            ],
          ),
          _gap,
          for (var i = 0; i < order.items.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            _ItemRow(item: order.items[i]),
          ],
          _gap,
          OrderTracker(step: order.step),
          _gap,
          InkWell(
            onTap: () => Navigator.pushNamed(context, Routes.trackOrder, arguments: order),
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
            child: Text(money(order.total), style: AppText.serif(24, weight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({required this.item});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    return Row(
      children: [
        ProductImage(product: product, size: 64, radius: 14),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.brand, style: AppText.brand(context), maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text(product.name, style: AppText.productName, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(product.priceLabel, style: AppText.price),
                  Text('× ${item.quantity}', style: AppText.caption(context)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
