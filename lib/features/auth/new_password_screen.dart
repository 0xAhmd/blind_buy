import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Step 3 of the reset flow: choose a new password.
class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: GlowBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back),
                ),
                const SizedBox(height: 32),
                Text('Create a new Password', style: AppText.serif(34, weight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(
                  'Create your new password. If you forget it, then you have to do forgot password again',
                  style: AppText.sans(14),
                ),
                const SizedBox(height: 24),
                const AppTextField(label: 'New Password', hint: 'Enter your New Password', obscure: true),
                const SizedBox(height: 16),
                const AppTextField(
                  label: 'Confirm Password',
                  hint: 'Enter your New Password Again',
                  obscure: true,
                ),
                const Spacer(),
                PrimaryButton(
                  label: 'Submit',
                  onPressed: () => Navigator.pushNamed(context, Routes.passwordUpdated),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
