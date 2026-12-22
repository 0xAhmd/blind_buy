import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// Serif title where one word/phrase ([accent]) is gold, e.g. "My *Scent* Wardrobe".
class TwoToneTitle extends StatelessWidget {
  const TwoToneTitle(this.text, {super.key, required this.accent, this.size = 30});

  final String text;
  final String accent;
  final double size;

  @override
  Widget build(BuildContext context) {
    final base = AppText.serif(size, weight: FontWeight.w600);
    final i = text.indexOf(accent);
    if (i < 0) return Text(text, style: base);
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: text.substring(0, i)),
          TextSpan(text: accent, style: const TextStyle(color: AppColors.primary)),
          TextSpan(text: text.substring(i + accent.length)),
        ],
      ),
    );
  }
}

/// Section heading ("Trending Now", "Order Summary"...).
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing, this.serif = false});

  final String text;
  final Widget? trailing;
  final bool serif;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: serif ? AppText.serif(24, weight: FontWeight.w600) : AppText.sectionTitle,
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
