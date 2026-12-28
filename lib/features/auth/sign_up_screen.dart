import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final problem = validateName(_name.text) ??
        validateEmail(_email.text) ??
        validatePassword(_password.text) ??
        validateConfirm(_password.text, _confirm.text);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.signUp(name: _name.text, email: _email.text, password: _password.text);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false);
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
                    AppTextField(controller: _name, hint: 'Full name', icon: Icons.person_rounded),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _email,
                      hint: 'Write your Email',
                      icon: Icons.email_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _password,
                      hint: 'Write your Password',
                      icon: Icons.password,
                      obscure: true,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _confirm,
                      hint: 'Confirm your Password',
                      icon: Icons.password,
                      obscure: true,
                    ),
                    const SizedBox(height: 24),
                    FormError(_error),
                    PrimaryButton(label: _busy ? 'Creating account...' : 'Register', onPressed: _busy ? null : _submit),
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
