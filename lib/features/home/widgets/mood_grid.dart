import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// One mood card: its name, height and picture.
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

/// "Shop By Mood": two columns of mood cards.
class MoodGrid extends StatelessWidget {
  const MoodGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _MoodColumn(moods: _leftMoods)),
        SizedBox(width: 16),
        Expanded(child: _MoodColumn(moods: _rightMoods)),
      ],
    );
  }
}

/// A vertical stack of mood cards.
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
