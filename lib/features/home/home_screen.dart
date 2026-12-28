import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';
import 'widgets/home_header.dart';
import 'widgets/learn_row.dart';
import 'widgets/mood_grid.dart';
import 'widgets/pick_of_the_week.dart';

/// The Home tab.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        // Bottom padding keeps the last item clear of the floating nav bar.
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: [
          const HomeHeader(),
          const SizedBox(height: 24),
          const SectionTitle('For You'),
          const SizedBox(height: 16),
          const PickOfTheWeek(),
          const SizedBox(height: 24),
          const SectionTitle('Trending Now'),
          const SizedBox(height: 16),
          SizedBox(
            height: 172,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: trendingProducts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 24),
              itemBuilder: (_, i) => ProductCard(product: trendingProducts[i]),
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('Shop By Mood'),
          const SizedBox(height: 16),
          const MoodGrid(),
          const SizedBox(height: 8),
          const SectionTitle('Learn'),
          const SizedBox(height: 16),
          for (final article in articles) LearnRow(article: article),
        ],
      ),
    );
  }
}
