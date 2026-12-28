import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Brand page (mock data is Dior for now).
class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const HeroHeader(image: AppAssets.diorHero),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(brandBlurb, style: AppText.serif(17, height: 1.35)),
                const SizedBox(height: 24),
                const GlassCard(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _BrandStat(value: '47', label: 'Fragrances'),
                      _BrandStat(value: '4.7', label: 'Avg Rating'),
                      _BrandStat(value: '45k', label: 'Reviews'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const SectionTitle('Collection', serif: true),
                const SizedBox(height: 8),
                for (var i = 0; i < diorProducts.length; i++)
                  ProductListTile(product: diorProducts[i], showDivider: i < diorProducts.length - 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandStat extends StatelessWidget {
  const _BrandStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppText.serif(26, weight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(label, style: AppText.serif(15, color: context.colors.textMuted)),
      ],
    );
  }
}
