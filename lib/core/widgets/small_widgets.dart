import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text.dart';
import 'glass_card.dart';

/// Big serif number on a glass tile with a label underneath (Owned / Wishlist / Tried).
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.value, required this.label, this.valueSize = 26});

  final String value;
  final String label;
  final double valueSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 79,
          child: GlassCard(
            radius: 20,
            padding: EdgeInsets.zero,
            child: Center(child: Text(value, style: AppText.serif(valueSize))),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: AppText.serif(16, color: context.colors.textMuted)),
      ],
    );
  }
}

/// Thin progress bar with a label (accords, nose profile, longevity).
class PreferenceBar extends StatelessWidget {
  const PreferenceBar({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    this.showPercent = true,
  });

  final String label;
  final double value; // 0..1
  final Color color;
  final bool showPercent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 64, child: Text(label, style: AppText.sans(14))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 4,
              color: color,
              backgroundColor: context.colors.outline,
            ),
          ),
        ),
        if (showPercent)
          SizedBox(
            width: 42,
            child: Text('${(value * 100).round()}%', textAlign: TextAlign.right, style: AppText.sans(12)),
          ),
      ],
    );
  }
}

/// Round placeholder picture of the user.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, this.radius = 20});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: context.colors.card,
      child: Icon(Icons.person_rounded, size: radius, color: context.colors.textSecondary),
    );
  }
}

/// Small coloured text button, used for Edit / Delete / Set as default.
class TextAction extends StatelessWidget {
  const TextAction(this.label, {super.key, required this.onTap, this.color});

  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(label, style: AppText.sans(13, color: color ?? AppColors.primary, weight: FontWeight.w600)),
      ),
    );
  }
}
