import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Step 4 of the reset flow: success.
class PasswordUpdatedScreen extends StatelessWidget {
  const PasswordUpdatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.backdrop,
      body: GlowBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 210,
                  height: 210,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                  child: const Icon(Icons.done_all, size: 110, color: AppColors.onPrimary),
                ),
                const SizedBox(height: 32),
                Text('Password Updated!', style: AppText.serif(34, weight: FontWeight.w600)),
                const Spacer(),
                PrimaryButton(
                  label: 'Back to Sign In',
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.signIn, (_) => false),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
