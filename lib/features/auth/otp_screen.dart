import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:blind_buy/core/core.dart';

/// Step 2 of the reset flow: 5-digit code.
class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  static const _length = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: GlowBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back),
                ),
                const SizedBox(height: 32),
                Text('OTP Code Verification', style: AppText.serif(34, weight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text.rich(
                  TextSpan(
                    style: AppText.sans(14),
                    children: [
                      const TextSpan(text: 'We have sent an OTP code to your email '),
                      TextSpan(
                        text: 'you@example.com',
                        style: AppText.sans(14, color: AppColors.primary, decoration: TextDecoration.underline),
                      ),
                      const TextSpan(text: '. Enter the OTP code below to verify'),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [for (var i = 0; i < _length; i++) const _OtpBox()],
                ),
                const SizedBox(height: 32),
                Center(child: Text("Didn't receive the code?", style: AppText.sans(16))),
                const SizedBox(height: 8),
                Center(
                  child: Text('Resend Code', style: AppText.sans(13, decoration: TextDecoration.underline)),
                ),
                const SizedBox(height: 32),
                PrimaryButton(label: 'Submit', onPressed: () => Navigator.pushNamed(context, Routes.newPassword)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  const _OtpBox();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      height: 60,
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        cursorColor: AppColors.primary,
        style: AppText.sans(22, weight: FontWeight.w600),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (value) {
          if (value.isNotEmpty) FocusScope.of(context).nextFocus();
        },
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: const Color(0xFF0B0F14),
          contentPadding: EdgeInsets.zero,
          border: _border(AppColors.primary),
          enabledBorder: _border(AppColors.primary),
          focusedBorder: _border(AppColors.textPrimary),
        ),
      ),
    );
  }

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color),
      );
}
