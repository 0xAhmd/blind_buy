import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Fragrances for one mood (the mood name is the route argument).
class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mood = ModalRoute.of(context)!.settings.arguments as String;
    final products = moodProducts[mood] ?? const <Product>[];
    return PageScaffold(
      title: mood,
      body: products.isEmpty
          ? Center(child: Text('Nothing here yet', style: AppText.sans(16, color: context.colors.textMuted)))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                Text('${products.length} fragrances', style: AppText.serif(14, color: context.colors.textMuted)),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                  children: [for (final product in products) ScentCard(product: product)],
                ),
              ],
            ),
    );
  }
}
