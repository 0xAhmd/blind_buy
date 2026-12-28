import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Step 1 of the reset flow: enter email.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _email = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final problem = validateEmail(_email.text);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final email = _email.text.trim().toLowerCase();
      final code = await authController.requestPasswordReset(email);
      if (!mounted) return;
      // No email service in local mode, so the code is shown on screen.
      showSnack(context, 'Demo code: $code', duration: const Duration(seconds: 30));
      setState(() => _busy = false);
      Navigator.pushNamed(context, Routes.otp, arguments: email);
    } on AuthException catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = e.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.backdrop,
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
                AppTextField(
                  controller: _email,
                  label: 'Email',
                  hint: 'Enter your Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const Spacer(),
                FormError(_error),
                PrimaryButton(label: _busy ? 'Sending...' : 'Continue', onPressed: _busy ? null : _submit),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
