import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// The big "Pick of the week" banner.
class PickOfTheWeek extends StatelessWidget {
  const PickOfTheWeek({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      // Minimum height instead of a fixed one, so the text can never overflow.
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 155),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // The image fills whatever size the text gives the card.
            Positioned.fill(
              child: Image.asset(AppAssets.pickOfTheWeek, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome, size: 16, color: Colors.white),
                      const SizedBox(width: 8),
                      Text('Pick of the week', style: AppText.sans(14, color: Colors.white, weight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('PARFUMS de MARLY', style: AppText.serif(13, color: Colors.white70)),
                  Text('Althaïr', style: AppText.serif(34, color: Colors.white, weight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 32,
                    child: FilledButton(
                      onPressed: () => Navigator.pushNamed(context, Routes.shop),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        textStyle: AppText.sans(13, weight: FontWeight.w600),
                      ),
                      child: const Text('Explore Now'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
