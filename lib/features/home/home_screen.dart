import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class _Mood {
  const _Mood(this.label, this.height, this.image);

  final String label;
  final double height;
  final String image;
}

const _leftMoods = [
  _Mood('Woody', 238, AppAssets.moodWoody),
  _Mood('Aquatic', 165, AppAssets.moodAquatic),
  _Mood('Smoky', 193, AppAssets.moodSmoky),
];

const _rightMoods = [
  _Mood('Aromatic', 165, AppAssets.moodAromatic),
  _Mood('Spicy', 193, AppAssets.moodSpicy),
  _Mood('Gourmand', 238, AppAssets.moodGourmand),
];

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
          const _HomeHeader(),
          const SizedBox(height: 24),
          const SectionTitle('For You'),
          const SizedBox(height: 16),
          const _PickOfTheWeek(),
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
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _MoodColumn(moods: _leftMoods)),
              SizedBox(width: 16),
              Expanded(child: _MoodColumn(moods: _rightMoods)),
            ],
          ),
          const SizedBox(height: 8),
          const SectionTitle('Learn'),
          const SizedBox(height: 16),
          for (final article in articles) _LearnRow(article: article),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SquareIconButton(
          icon: Icons.menu,
          size: 36,
          onTap: () => Scaffold.of(context).openDrawer(),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  style: AppText.serif(32, weight: FontWeight.w600),
                  children: const [
                    TextSpan(text: 'Blind '),
                    TextSpan(text: 'Buy', style: TextStyle(color: AppColors.primary)),
                  ],
                ),
              ),
              Text(
                'Discover your obsession',
                style: AppText.serif(14, style: FontStyle.italic, color: context.colors.textSecondary),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => Navigator.pushNamed(context, Routes.notifications),
          icon: const Icon(Icons.notifications_none_rounded, size: 26),
        ),
        const UserAvatar(radius: 20),
      ],
    );
  }
}

class _PickOfTheWeek extends StatelessWidget {
  const _PickOfTheWeek();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      // Minimum height instead of a fixed one, so the text can never overflow.
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 155),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // The image fills whatever size the text gives the card.
            Positioned.fill(
              child: Image.asset(AppAssets.pickOfTheWeek, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome, size: 16, color: Colors.white),
                      const SizedBox(width: 8),
                      Text('Pick of the week', style: AppText.sans(14, color: Colors.white, weight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('PARFUMS de MARLY', style: AppText.serif(13, color: Colors.white70)),
                  Text('Althaïr', style: AppText.serif(34, color: Colors.white, weight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 32,
                    child: FilledButton(
                      onPressed: () => Navigator.pushNamed(context, Routes.shop),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        textStyle: AppText.sans(13, weight: FontWeight.w600),
                      ),
                      child: const Text('Explore Now'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodColumn extends StatelessWidget {
  const _MoodColumn({required this.moods});

  final List<_Mood> moods;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final mood in moods)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GlassCard(
              height: mood.height,
              padding: const EdgeInsets.all(12),
              onTap: () => Navigator.pushNamed(context, Routes.mood, arguments: mood.label),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        mood.image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(mood.label, style: AppText.sans(16, weight: FontWeight.w600)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _LearnRow extends StatelessWidget {
  const _LearnRow({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GlassCard(
        radius: 16,
        onTap: () => Navigator.pushNamed(context, Routes.learn),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.category, style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text(article.title, style: AppText.sans(14, weight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.arrow_forward, size: 22),
          ],
        ),
      ),
    );
  }
}
