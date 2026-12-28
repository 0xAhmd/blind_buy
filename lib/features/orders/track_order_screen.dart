import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Package tracking page for one order (passed as the route argument).
class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments as Order;
    return PageScaffold(
      title: 'Track Package',
      // The status follows the clock, so rebuild every few seconds.
      body: PeriodicRebuild(
        builder: (context) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            const SectionTitle('Tracking Information', serif: true),
            const SizedBox(height: 16),
            _InfoCard(order: order),
            const SizedBox(height: 24),
            const SectionTitle('Package Location Details', serif: true),
            const SizedBox(height: 4),
            const _TapHint(),
            const SizedBox(height: 16),
            _MapPlaceholder(order: order),
            const SizedBox(height: 24),
            const SectionTitle('Tracking History', serif: true),
            const SizedBox(height: 16),
            _Timeline(events: order.timeline(DateTime.now())),
            const SizedBox(height: 24),
            const SectionTitle('Package Info', serif: true),
            const SizedBox(height: 16),
            _PackageInfo(order: order),
          ],
        ),
      ),
    );
  }
}

/// "Label ........ value" row.
class _KeyValue extends StatelessWidget {
  const _KeyValue(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = AppText.sans(14, weight: bold ? FontWeight.w600 : FontWeight.w400);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: style),
          const SizedBox(width: 16),
          Expanded(child: Text(value, textAlign: TextAlign.right, style: bold ? style : AppText.caption(context))),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.order});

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
            _KeyValue('Delivered', formatDateTime(order.stepTime(OrderStatus.delivered), now))
          else
            _KeyValue('Estimated Delivery', formatDate(order.estimatedDelivery)),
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
          _KeyValue('Order', '#${order.number}'),
          _KeyValue('Order Date', formatDate(order.placedAt)),
          _KeyValue('Service Type', order.deliveryTitle),
          _KeyValue('Items', '${order.itemCount}'),
          const _KeyValue('Shipping from', 'Cairo, Egypt'),
          _KeyValue('Delivery Address', order.address.line),
        ],
      ),
    );
  }
}

class _TapHint extends StatelessWidget {
  const _TapHint();

  @override
  Widget build(BuildContext context) => Text('Tap for more info', style: AppText.caption(context));
}

/// Map picture with the route. Tap it to open the full-screen map.
/// It is a stand-in image; swap it for a real map widget later.
class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder({required this.order});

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

class _Timeline extends StatelessWidget {
  const _Timeline({required this.events});

  final List<TrackingEvent> events;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < events.length; i++)
          _TimelineRow(event: events[i], isFirst: i == 0, isLast: i == events.length - 1),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.event, required this.isFirst, required this.isLast});

  final TrackingEvent event;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 14,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFirst ? AppColors.primary : context.colors.textMuted,
                  ),
                ),
                if (!isLast) Expanded(child: Container(width: 1, color: context.colors.divider)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title, style: AppText.sans(14, weight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(event.place, style: AppText.caption(context)),
                  Text(event.time, style: AppText.caption(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PackageInfo extends StatelessWidget {
  const _PackageInfo({required this.order});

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
          _KeyValue('Subtotal', money(totals.subtotal)),
          _KeyValue('Promo BLINDBUY15', '−${money(totals.discount)}'),
          _KeyValue('Shipping', totals.shipping == 0 ? 'FREE' : money(totals.shipping)),
          _KeyValue('VAT (14%)', money(totals.vat)),
          _KeyValue('Total', money(totals.total), bold: true),
          _KeyValue('Paid with', order.paymentTitle),
        ],
      ),
    );
  }
}
