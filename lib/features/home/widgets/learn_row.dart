import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// One article preview that opens the Learn screen.
class LearnRow extends StatelessWidget {
  const LearnRow({super.key, required this.article});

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
