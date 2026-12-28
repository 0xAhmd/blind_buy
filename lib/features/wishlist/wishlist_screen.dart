import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:blind_buy/core/core.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  /// Copies the wishlist as text, ready to paste into any chat or note.
  Future<void> _copyList(BuildContext context) async {
    final items = wishlistController.wishlist;
    if (items.isEmpty) {
      showSnack(context, 'Your wishlist is empty');
      return;
    }
    final text = ['My Blind Buy wishlist', for (final p in items) '• ${p.brand} — ${p.name}'].join('\n');
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) showSnack(context, 'Wishlist copied. Paste it anywhere to share.');
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Wishlist',
      trailing: GestureDetector(
        onTap: () => _copyList(context),
        child: const Icon(Icons.ios_share, size: 24),
      ),
      body: ListenableBuilder(
        listenable: wishlistController,
        builder: (context, _) {
          final items = wishlistController.wishlist;
          if (items.isEmpty) {
            return Center(
              child: Text(
                'Tap the heart on a fragrance to save it here',
                textAlign: TextAlign.center,
                style: AppText.sans(16, color: context.colors.textMuted),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              Text('Results · ${items.length} fragrances', style: AppText.serif(14, color: context.colors.textMuted)),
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
