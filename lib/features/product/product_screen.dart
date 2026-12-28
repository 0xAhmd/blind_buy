import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int _quantity = 1;

  Product get _product => widget.product;

  @override
  Widget build(BuildContext context) {
    final related = trendingProducts.where((p) => p != _product).toList();
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          HeroHeader(
            image: _product.hero ?? _product.image,
            tint: _product.tint,
            trailing: SquareIconButton(
              icon: wishlistController.isWished(_product) ? Icons.favorite : Icons.favorite_border,
              size: 40,
              onTap: () => setState(() => wishlistController.toggleWish(_product)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _noteChips(),
                const SizedBox(height: 24),
                _titleBlock(context),
                const SizedBox(height: 24),
                const SectionTitle('Fragrance Pyramid'),
                const SizedBox(height: 16),
                _pyramid(),
                const SizedBox(height: 24),
                const SectionTitle('Main Accords'),
                const SizedBox(height: 16),
                for (final accord in mainAccords) ...[
                  PreferenceBar(
                    label: accord.name,
                    value: accord.value,
                    color: AppColors.primary,
                    showPercent: false,
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 12),
                const SectionTitle('Wearability', serif: true),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    Expanded(child: StatTile(value: '8-12 hrs', label: 'Longevity', valueSize: 20)),
                    SizedBox(width: 12),
                    Expanded(child: StatTile(value: 'Heavy', label: 'Projection', valueSize: 20)),
                    SizedBox(width: 12),
                    Expanded(child: StatTile(value: 'Fall', label: 'Season', valueSize: 20)),
                  ],
                ),
                const SizedBox(height: 24),
                const SectionTitle('You may also like', serif: true),
                const SizedBox(height: 16),
                SizedBox(
                  height: 172,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: related.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 24),
                    itemBuilder: (_, i) => ProductCard(product: related[i]),
                  ),
                ),
                const SizedBox(height: 24),
                _purchaseCard(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _noteChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final note in noteFilters) ...[NoteChip(note), const SizedBox(width: 12)],
        ],
      ),
    );
  }

  Widget _titleBlock(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, Routes.brand),
          child: Text(_product.brand, style: AppText.sans(14, color: context.colors.textSecondary, weight: FontWeight.w600)),
        ),
        const SizedBox(height: 4),
        Text(_product.name, style: AppText.serif(32, weight: FontWeight.w600)),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < 5; i++) const Icon(Icons.star_rounded, size: 18, color: AppColors.primary),
            const SizedBox(width: 12),
            Text('5 Stars · 3,847 reviews', style: AppText.caption(context)),
          ],
        ),
      ],
    );
  }

  Widget _pyramid() {
    return Column(
      children: [
        for (final level in scentPyramid.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 56,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(level.key, style: AppText.sans(14, weight: FontWeight.w500)),
                  ),
                ),
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [for (final note in level.value) NoteChip(note)],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _purchaseCard(BuildContext context) {
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${_product.size} · EDP', style: AppText.sans(14)),
                  const SizedBox(height: 4),
                  Text('\$${_product.price.toStringAsFixed(0)}', style: AppText.serif(26, weight: FontWeight.w600)),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Quantity: $_quantity', style: AppText.sans(14)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      SquareIconButton(
                        icon: Icons.remove,
                        onTap: () => setState(() {
                          if (_quantity > 1) _quantity--;
                        }),
                      ),
                      const SizedBox(width: 8),
                      SquareIconButton(icon: Icons.add, onTap: () => setState(() => _quantity++)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            label: 'Add to Cart',
            height: 44,
            onPressed: () {
              cartController.addToCart(_product, _quantity);
              showSnack(context, '${_product.name} × $_quantity added to cart');
            },
          ),
        ],
      ),
    );
  }
}
