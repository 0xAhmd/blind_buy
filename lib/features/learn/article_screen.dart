import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// One article from The Nose (passed as the route argument).
class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final article = ModalRoute.of(context)!.settings.arguments as Article;
    return PageScaffold(
      title: 'The Nose',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          Text(article.category, style: AppText.sans(13, color: AppColors.primary, weight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(article.title, style: AppText.serif(32, weight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.schedule, size: 16, color: context.colors.textMuted),
              const SizedBox(width: 6),
              Text(article.readTime, style: AppText.caption(context)),
            ],
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Divider()),
          for (final paragraph in article.body)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(paragraph, style: AppText.sans(16, color: context.colors.textSecondary).copyWith(height: 1.6)),
            ),
        ],
      ),
    );
  }
}
