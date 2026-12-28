import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/shop_controller.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../utils/helpers.dart';
import 'buttons.dart';
import 'glass_card.dart';
import 'product_image.dart';

void _openProduct(BuildContext context, Product product) =>
    Navigator.pushNamed(context, Routes.product, arguments: product);

/// Small square card for horizontal lists (Home "Trending", Shop "Offers").
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.width = 115, this.badge});

  final Product product;
  final double width;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openProduct(context, product),
      child: SizedBox(
        width: width,
        child: Column(
          children: [
            Stack(
              children: [
                ProductImage(product: product, size: width),
                if (badge != null)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        badge!,
                        style: AppText.sans(11, color: AppColors.onPrimary, weight: FontWeight.w700),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              product.brand,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppText.sans(13, weight: FontWeight.w600),
            ),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppText.caption(context),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grid card (Collections, Wishlist): glass card with image, brand and name.
class ScentCard extends StatelessWidget {
  const ScentCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => _openProduct(context, product),
      child: Column(
        children: [
          ProductImage(product: product, radius: 16),
          const SizedBox(height: 12),
          Text(
            product.brand,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppText.sans(14, weight: FontWeight.w600),
          ),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppText.sans(13),
          ),
        ],
      ),
    );
  }
}

/// Row used by Search, Shop and the brand page: thumbnail, text, price, "+" button.
class ProductListTile extends StatelessWidget {
  const ProductListTile({super.key, required this.product, this.showDivider = true});

  final Product product;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => _openProduct(context, product),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                ProductImage(product: product, size: 79, radius: 16),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.brand, style: AppText.brand(context), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(product.name, style: AppText.productName, maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(product.priceLabel, style: AppText.price),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                SquareIconButton(
                  icon: Icons.add,
                  onTap: () {
                    shopController.addToCart(product);
                    showSnack(context, '${product.name} added to cart');
                  },
                ),
              ],
            ),
          ),
        ),
        if (showDivider) const Divider(),
      ],
    );
  }
}
