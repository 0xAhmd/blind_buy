import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../utils/helpers.dart';
import 'surface_card.dart';

/// Three numbered steps: Address - Payment - Review. [current] is 0, 1 or 2.
class CheckoutStepper extends StatelessWidget {
  const CheckoutStepper({super.key, required this.current});

  final int current;

  static const _labels = ['Address', 'Payment', 'Review'];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _labels.length; i++) ...[
          _Step(index: i, label: _labels[i], current: current),
          if (i < _labels.length - 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 21),
                child: Container(height: 1, color: i < current ? AppColors.primary : AppColors.divider),
              ),
            ),
        ],
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.index, required this.label, required this.current});

  final int index;
  final String label;
  final int current;

  @override
  Widget build(BuildContext context) {
    final done = index < current;
    final active = index <= current;
    return SizedBox(
      width: 56,
      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? AppColors.primary : AppColors.card,
            ),
            child: Center(
              child: done
                  ? const Icon(Icons.check, color: AppColors.onPrimary)
                  : Text(
                      '${index + 1}',
                      style: AppText.sans(16, color: active ? AppColors.onPrimary : AppColors.textSecondary, weight: FontWeight.w600),
                    ),
            ),
          ),
          const SizedBox(height: 8),
          Text(label, style: AppText.sans(12, color: active ? AppColors.textPrimary : AppColors.textMuted)),
        ],
      ),
    );
  }
}

/// Card with a radio dot on the left (addresses, delivery options, saved cards).
class SelectableCard extends StatelessWidget {
  const SelectableCard({super.key, required this.selected, required this.onTap, required this.child});

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      borderColor: selected ? AppColors.primary : null,
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: selected ? AppColors.primary : AppColors.textSecondary, width: 1.5),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 16),
          Expanded(child: child),
        ],
      ),
    );
  }
}

/// Price breakdown. Promo BLINDBUY15 = 15% off, VAT = 14% of the discounted price.
class OrderTotals {
  const OrderTotals(this.subtotal, {this.shipping = 0});

  final double subtotal;
  final double shipping;

  double get discount => subtotal * 0.15;
  double get vat => (subtotal - discount) * 0.14;
  double get total => subtotal - discount + vat + shipping;
}

class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({super.key, required this.totals, required this.itemCount});

  final OrderTotals totals;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        children: [
          _row('Subtotal ($itemCount items)', money(totals.subtotal)),
          const _Gap(),
          _row('Promo — BLINDBUY15', '−${money(totals.discount)}'),
          const _Gap(),
          _row('Shipping', totals.shipping == 0 ? 'FREE' : money(totals.shipping)),
          const _Gap(),
          _row('VAT (14%)', money(totals.vat)),
          const _Gap(),
          _row('Total', money(totals.total), bold: true),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    final style = AppText.sans(bold ? 16 : 14, weight: bold ? FontWeight.w600 : FontWeight.w400);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(label, style: style), Text(value, style: style)],
    );
  }
}

class _Gap extends StatelessWidget {
  const _Gap();

  @override
  Widget build(BuildContext context) =>
      const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider());
}

/// 4-step tracker: Placed - Confirmed - Shipped - Success. [step] = last completed (0..3).
class OrderTracker extends StatelessWidget {
  const OrderTracker({super.key, required this.step});

  final int step;

  static const _labels = ['Placed', 'Confirmed', 'Shipped', 'Success'];
  static const _icons = [
    Icons.receipt_long_outlined,
    Icons.check_circle_outline,
    Icons.local_shipping_outlined,
    Icons.verified_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _labels.length; i++) ...[
          SizedBox(
            width: 56,
            child: Column(
              children: [
                Icon(_icons[i], size: 20, color: i <= step ? AppColors.primary : AppColors.textMuted),
                const SizedBox(height: 4),
                Text(
                  _labels[i],
                  style: AppText.sans(11, color: i <= step ? AppColors.textPrimary : AppColors.textMuted),
                ),
              ],
            ),
          ),
          if (i < _labels.length - 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Container(height: 1, color: i < step ? AppColors.primary : AppColors.divider),
              ),
            ),
        ],
      ],
    );
  }
}
