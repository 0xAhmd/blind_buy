import 'package:flutter/material.dart';

import '../theme/app_palette.dart';


/// Rounded hero banner at the top of sign in / sign up.
class AuthHero extends StatelessWidget {
  const AuthHero({super.key, required this.image, this.height = 157});

  final String image;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.asset(image, height: height, width: double.infinity, fit: BoxFit.cover),
    );
  }
}

/// Page with a soft gold glow from the top (forgot-password flow).
class GlowBackground extends StatelessWidget {
  const GlowBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.1,
            colors: [const Color(0x66C8860A), context.colors.backdrop],
          ),
        ),
        child: child,
      ),
    );
  }
}
