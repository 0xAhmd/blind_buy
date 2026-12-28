import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// Gold pill used for order status ("Shipped") and address labels ("Home").
class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0x33C8860A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(label, style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w600)),
    );
  }
}

/// Rounded chip for scent notes ("citrus", "Grapefruit").
class NoteChip extends StatelessWidget {
  const NoteChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [AppColors.glassStart, AppColors.glassEnd]),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(label, style: AppText.sans(13)),
    );
  }
}
