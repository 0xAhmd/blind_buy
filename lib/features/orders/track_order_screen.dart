import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Package tracking page. All values are mock data.
class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Track Package',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: const [
          SectionTitle('Tracking Information', serif: true),
          SizedBox(height: 16),
          _InfoCard(),
          SizedBox(height: 24),
          SectionTitle('Package Location Details', serif: true),
          SizedBox(height: 4),
          _TapHint(),
          SizedBox(height: 16),
          _MapPlaceholder(),
          SizedBox(height: 24),
          SectionTitle('Tracking History', serif: true),
          SizedBox(height: 16),
          _Timeline(),
          SizedBox(height: 24),
          SectionTitle('Package Info', serif: true),
          SizedBox(height: 16),
          _PackageInfo(),
        ],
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
          Expanded(child: Text(value, textAlign: TextAlign.right, style: bold ? style : AppText.caption)),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard();

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        children: [
          Text('1Z999AA1234567890', style: AppText.sans(18, weight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('UPS Ground', style: AppText.caption),
          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider()),
          const _KeyValue('Estimated Delivery', 'Tomorrow, March 16, By: 8:00PM'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(
              children: [
                Text('Current Status', style: AppText.sans(14)),
                const Spacer(),
                const StatusChip('In Transit'),
              ],
            ),
          ),
          const _KeyValue('Shipped Date', 'March 14, 2024'),
          const _KeyValue('Service Type', 'UPS Ground'),
          const _KeyValue('Weight', '2.1 lbs'),
          const _KeyValue('Shipping from', 'Los Angeles, CA'),
          const _KeyValue('Delivery Address', 'New York, NY 10001'),
        ],
      ),
    );
  }
}

class _TapHint extends StatelessWidget {
  const _TapHint();

  @override
  Widget build(BuildContext context) => Text('Tap for more info', style: AppText.caption);
}

/// Stand-in for the map. Swap for a real map widget later.
class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      height: 220,
      onTap: () => showSnack(context, 'Map coming soon'),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.map_outlined, size: 48, color: AppColors.primary),
            const SizedBox(height: 8),
            Text('Map preview', style: AppText.sans(14, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < trackingEvents.length; i++)
          _TimelineRow(event: trackingEvents[i], isFirst: i == 0, isLast: i == trackingEvents.length - 1),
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
                    color: isFirst ? AppColors.primary : AppColors.textMuted,
                  ),
                ),
                if (!isLast) Expanded(child: Container(width: 1, color: AppColors.divider)),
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
                  Text(event.place, style: AppText.caption),
                  Text(event.time, style: AppText.caption),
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
  const _PackageInfo();

  // Subtotal + shipping + tax = total.
  static const _subtotal = 374.99;
  static const _shipping = 9.99;
  static const _tax = 7.20;

  @override
  Widget build(BuildContext context) {
    const total = _subtotal + _shipping + _tax;
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              ProductImage(product: hommeIntense, size: 79, radius: 16),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Homme Intense EDP', style: AppText.sans(15, weight: FontWeight.w500)),
                    const SizedBox(height: 2),
                    Text('DIOR', style: AppText.brand),
                    const SizedBox(height: 6),
                    Text('Total Paid: ${money(total)}', style: AppText.price),
                  ],
                ),
              ),
            ],
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider()),
          _KeyValue('Subtotal', money(_subtotal)),
          _KeyValue('Shipping', money(_shipping)),
          _KeyValue('Tax', money(_tax)),
          _KeyValue('Total', money(total), bold: true),
        ],
      ),
    );
  }
}
