import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'perfume_icon.dart';

/// Rounded hero banner at the top of sign in / sign up (placeholder for the photo).
class AuthHero extends StatelessWidget {
  const AuthHero({super.key, this.height = 157, this.tint = const Color(0xFF7A3E12)});

  final double height;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [tint, AppColors.black],
        ),
      ),
      child: const Center(child: PerfumeIcon(size: 90, color: Colors.white54)),
    );
  }
}

/// Black page with a soft gold glow from the top (forgot-password flow).
class GlowBackground extends StatelessWidget {
  const GlowBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.1,
            colors: [Color(0x66C8860A), Colors.black],
          ),
        ),
        child: child,
      ),
    );
  }
}
