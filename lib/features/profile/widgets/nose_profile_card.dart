import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Bars showing the favourite scent families.
class NoseProfileCard extends StatelessWidget {
  const NoseProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Scent Preferences Breakdown', style: AppText.sans(14, weight: FontWeight.w500)),
          const SizedBox(height: 16),
          const PreferenceBar(label: 'Aquatic', value: 0.8, color: AppColors.aquatic),
          const SizedBox(height: 12),
          const PreferenceBar(label: 'Fresh', value: 0.6, color: AppColors.fresh),
          const SizedBox(height: 12),
          const PreferenceBar(label: 'Sweet', value: 0.5, color: AppColors.primary),
          const SizedBox(height: 12),
          const PreferenceBar(label: 'Woody', value: 0.3, color: AppColors.woody),
        ],
      ),
    );
  }
}
