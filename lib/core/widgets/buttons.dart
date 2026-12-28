import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text.dart';
import 'glass_card.dart';

/// Full-width gold button.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed, this.height = 52});

  final String label;
  final VoidCallback? onPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: AppText.button,
        ),
        child: Text(label),
      ),
    );
  }
}

/// Full-width outlined button.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({super.key, required this.label, required this.onPressed, this.height = 52});

  final String label;
  final VoidCallback? onPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: context.colors.textPrimary,
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: AppText.sans(16, weight: FontWeight.w600),
        ),
        child: Text(label),
      ),
    );
  }
}

/// Small rounded glass button with an icon (the "+" and edit buttons).
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({super.key, required this.icon, this.onTap, this.size = 32});

  final IconData icon;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: GlassCard(
        radius: 10,
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: Center(child: Icon(icon, size: size * 0.6, color: context.colors.textPrimary)),
      ),
    );
  }
}
