import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text.dart';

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
                Icon(_icons[i], size: 20, color: i <= step ? AppColors.primary : context.colors.textMuted),
                const SizedBox(height: 4),
                Text(
                  _labels[i],
                  style: AppText.sans(11, color: i <= step ? context.colors.textPrimary : context.colors.textMuted),
                ),
              ],
            ),
          ),
          if (i < _labels.length - 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Container(height: 1, color: i < step ? AppColors.primary : context.colors.divider),
              ),
            ),
        ],
      ],
    );
  }
}
