import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      // Already signed in from a remembered session? Skip onboarding.
      final next = authController.isSignedIn ? Routes.main : Routes.onboarding;
      Navigator.pushReplacementNamed(context, next);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const AlwaysDark(
      child: Scaffold(body: Center(child: PerfumeIcon(size: 177))),
    );
  }
}
