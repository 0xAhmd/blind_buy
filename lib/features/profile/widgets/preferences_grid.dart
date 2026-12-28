import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// The four "My Preferences" tiles.
class PreferencesGrid extends StatelessWidget {
  const PreferencesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _PreferenceTile(title: 'Favorite Season', value: 'Fall', hint: 'Tap to change')),
              SizedBox(width: 16),
              Expanded(child: _PreferenceTile(title: 'Budget', value: '\$100–\$500', hint: 'Tap to change')),
            ],
          ),
        ),
        SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _PreferenceTile(title: 'Longevity', value: 'Long', progress: 0.7)),
              SizedBox(width: 16),
              Expanded(child: _PreferenceTile(title: 'Projection', value: 'Heavy', progress: 0.85)),
            ],
          ),
        ),
      ],
    );
  }
}

/// One preference tile, with a hint or a progress bar.
class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({required this.title, required this.value, this.hint, this.progress});

  final String title;
  final String value;
  final String? hint;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.sans(13, weight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(value, style: AppText.serif(22, weight: FontWeight.w600)),
          if (hint != null) ...[
            const SizedBox(height: 8),
            Text(hint!, style: AppText.sans(12, color: context.colors.textMuted)),
          ],
          if (progress != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                color: AppColors.primary,
                backgroundColor: context.colors.outline,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
