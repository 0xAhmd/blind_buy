import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Wishlist',
      trailing: GestureDetector(
        onTap: () => showSnack(context, 'Share wishlist'),
        child: const Icon(Icons.ios_share, size: 24),
      ),
      body: ListenableBuilder(
        listenable: shopController,
        builder: (context, _) {
          final items = shopController.wishlist;
          if (items.isEmpty) {
            return Center(
              child: Text(
                'Tap the heart on a fragrance to save it here',
                textAlign: TextAlign.center,
                style: AppText.sans(16, color: AppColors.textMuted),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              Text('Results · ${items.length} fragrances', style: AppText.serif(14, color: AppColors.textMuted)),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
                children: [for (final product in items) ScentCard(product: product)],
              ),
            ],
          );
        },
      ),
    );
  }
}
