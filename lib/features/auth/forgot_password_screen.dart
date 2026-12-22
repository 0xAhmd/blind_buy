import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Step 1 of the reset flow: enter email.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back),
                    ),
                    Text('Need help ?', style: AppText.sans(13, decoration: TextDecoration.underline)),
                  ],
                ),
                const SizedBox(height: 32),
                Text('Reset Your Password', style: AppText.serif(34, weight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(
                  'Please enter your email and we will send an OTP code in the next step to reset your password',
                  style: AppText.sans(14),
                ),
                const SizedBox(height: 16),
                const AppTextField(
                  label: 'Email',
                  hint: 'Enter your Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const Spacer(),
                PrimaryButton(label: 'Continue', onPressed: () => Navigator.pushNamed(context, Routes.otp)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
