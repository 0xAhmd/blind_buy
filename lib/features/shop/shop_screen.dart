import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'The Shop',
      trailing: const _CartButton(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          const _LimitedOfferCard(),
          const SizedBox(height: 24),
          const SectionTitle('Offers'),
          const SizedBox(height: 16),
          SizedBox(
            height: 172,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: trendingProducts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (_, i) => ProductCard(product: trendingProducts[i], badge: '-20%'),
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('All Products'),
          const SizedBox(height: 8),
          for (var i = 0; i < products.length; i++)
            ProductListTile(product: products[i], showDivider: i < products.length - 1),
        ],
      ),
    );
  }
}

/// Cart icon with an item-count badge (hidden while the cart is empty).
class _CartButton extends StatelessWidget {
  const _CartButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, Routes.cart),
      child: SizedBox(
        width: 40,
        height: 40,
        child: ListenableBuilder(
          listenable: shopController,
          builder: (context, _) {
            final count = shopController.itemCount;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                const Center(child: Icon(Icons.shopping_cart_rounded, size: 28)),
                if (count > 0)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      constraints: const BoxConstraints(minWidth: 18),
                      height: 18,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(9), color: AppColors.primary),
                      child: Text(
                        '$count',
                        style: AppText.sans(11, color: AppColors.onPrimary, weight: FontWeight.w700),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LimitedOfferCard extends StatelessWidget {
  const _LimitedOfferCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => Navigator.pushNamed(context, Routes.product, arguments: aventus),
      child: SizedBox(
        height: 150,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.local_offer, size: 16, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text('Limited Offer', style: AppText.sans(13, color: AppColors.primary, weight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('CREED', style: AppText.sans(13, color: context.colors.textSecondary)),
                  Text('Aventus Batch 24xor', style: AppText.serif(24, weight: FontWeight.w600, height: 1.1)),
                  const SizedBox(height: 8),
                  Text('02:12:21', style: AppText.serif(24, color: AppColors.primary, weight: FontWeight.w600)),
                ],
              ),
            ),
            Image.asset(AppAssets.aventusCutout, height: 150),
          ],
        ),
      ),
    );
  }
}
