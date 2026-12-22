import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AuthHero(image: AppAssets.signUpHero, height: 179),
              const SizedBox(height: 16),
              const TwoToneTitle("Let's Setup Your Account", accent: "Let's", size: 32),
              const SizedBox(height: 24),
              SurfaceCard(
                radius: 32,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const AppTextField(hint: 'Full name', icon: Icons.person_rounded),
                    const SizedBox(height: 16),
                    const AppTextField(
                      hint: 'Write your Email',
                      icon: Icons.email_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    const AppTextField(hint: 'Write your Password', icon: Icons.password, obscure: true),
                    const SizedBox(height: 16),
                    const AppTextField(hint: 'Confirm your Password', icon: Icons.password, obscure: true),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Register',
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false),
                    ),
                    const SizedBox(height: 16),
                    Text.rich(
                      textAlign: TextAlign.center,
                      TextSpan(
                        style: AppText.sans(13),
                        children: [
                          const TextSpan(text: 'By Signing Up You Agree To Our '),
                          TextSpan(text: 'Terms & Privacy Policy', style: AppText.link),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text.rich(
                    TextSpan(
                      style: AppText.sans(14),
                      children: [
                        const TextSpan(text: 'Already have an account? '),
                        TextSpan(text: 'Sign In', style: AppText.sans(14, color: AppColors.primary)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
