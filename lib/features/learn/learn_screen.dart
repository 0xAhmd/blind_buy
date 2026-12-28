import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'The Nose',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const SectionTitle('Latest Articles'),
          const SizedBox(height: 16),
          for (var i = 0; i < articles.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ArticleCard(number: i + 1, article: articles[i]),
            ),
        ],
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.number, required this.article});

  final int number;
  final Article article;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 16,
      onTap: () => Navigator.pushNamed(context, Routes.article, arguments: article),
      child: Row(
        children: [
          SizedBox(
            width: 54,
            height: 54,
            child: GlassCard(
              radius: 14,
              padding: EdgeInsets.zero,
              child: Center(
                child: Text(number.toString().padLeft(2, '0'), style: AppText.serif(22, weight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(article.category, style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(article.title, style: AppText.sans(14, weight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text('${article.readTime} · ${article.category}', style: AppText.caption(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
