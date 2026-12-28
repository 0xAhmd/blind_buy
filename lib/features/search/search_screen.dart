import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.onBack});

  /// Called by the back arrow (the shell switches back to the Home tab).
  final VoidCallback? onBack;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = products
        .where((p) => '${p.brand} ${p.name}'.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          PageHeader(title: 'Find a Scent', accent: 'Scent', onBack: widget.onBack),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: GlassCard(
              height: 48,
              radius: 16,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.search, size: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      onChanged: (value) => setState(() => _query = value),
                      cursorColor: AppColors.primary,
                      style: AppText.sans(14),
                      decoration: InputDecoration.collapsed(
                        hintText: 'What are you looking for ?',
                        hintStyle: AppText.sans(14, color: context.colors.textSecondary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Results · ${results.length} fragrances',
                style: AppText.serif(14, color: context.colors.textMuted),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
              children: [for (final product in results) ProductListTile(product: product)],
            ),
          ),
        ],
      ),
    );
  }
}
