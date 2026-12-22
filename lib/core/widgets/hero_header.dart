import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'buttons.dart';
import 'perfume_icon.dart';

/// Wide image at the top of the product and brand pages, fading into the page
/// background, with a back button and an optional [trailing] widget on top.
class HeroHeader extends StatelessWidget {
  const HeroHeader({
    super.key,
    this.image,
    this.tint = AppColors.card,
    this.trailing,
    this.height = 294,
  });

  final String? image;
  final Color tint;
  final Widget? trailing;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (image == null)
            ColoredBox(color: tint, child: const Center(child: PerfumeIcon(size: 120, color: Colors.white54)))
          else
            Image.asset(image!, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, AppColors.background],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SquareIconButton(icon: Icons.arrow_back, size: 40, onTap: () => Navigator.maybePop(context)),
                  if (trailing != null) trailing!,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
