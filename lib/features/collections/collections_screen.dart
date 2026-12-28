import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({super.key});

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  static const _tabs = ['Owned', 'Wishlist', 'Tried'];
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: [
          const TwoToneTitle('My Scent Wardrobe', accent: 'Scent'),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(child: StatTile(value: '24', label: 'Owned')),
              SizedBox(width: 16),
              Expanded(child: StatTile(value: '88', label: 'Wishlist')),
              SizedBox(width: 16),
              Expanded(child: StatTile(value: '39', label: 'Tried')),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              for (var i = 0; i < _tabs.length; i++) ...[
                _TabLabel(label: _tabs[i], selected: i == _tab, onTap: () => setState(() => _tab = i)),
                const SizedBox(width: 16),
              ],
            ],
          ),
          const SizedBox(height: 24),
          // Presentation only: every tab shows the same mock grid for now.
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.7,
            children: [
              for (final product in wishlistProducts.take(5)) ScentCard(product: product),
              const _AddScentCard(),
            ],
          ),
        ],
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // No IntrinsicWidth here: it sized the tab too narrow and the label wrapped
    // ("Owne/d"). A Row gives each tab its natural width, and softWrap: false
    // guarantees a label never breaks onto a second line.
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: selected ? AppColors.primary : Colors.transparent, width: 2),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          softWrap: false,
          style: AppText.sans(
            14,
            color: selected ? AppColors.primary : context.colors.textSecondary,
            weight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _AddScentCard extends StatelessWidget {
  const _AddScentCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => Navigator.pushNamed(context, Routes.shop),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.add, size: 48),
            const SizedBox(height: 8),
            Text('Add a new Scent', style: AppText.sans(13, weight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
