import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final problem = validateEmail(_email.text) ?? (_password.text.isEmpty ? 'Please enter your password' : null);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.signIn(email: _email.text, password: _password.text, remember: _remember);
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
              const AuthHero(image: AppAssets.signInHero),
              const SizedBox(height: 16),
              const TwoToneTitle('Welcome Back, you have been missed!', accent: 'Welcome', size: 32),
              const SizedBox(height: 24),
              SurfaceCard(
                radius: 32,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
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
                    _rememberRow(context),
                    const SizedBox(height: 24),
                    FormError(_error),
                    PrimaryButton(label: _busy ? 'Logging in...' : 'Log In', onPressed: _busy ? null : _submit),
                    const SizedBox(height: 24),
                    Text('— Or Log In With —', style: AppText.caption(context)),
                    const SizedBox(height: 16),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SocialButton(
                          provider: 'Instagram',
                          child: Icon(Icons.camera_alt_outlined, color: Colors.pinkAccent),
                        ),
                        SizedBox(width: 8),
                        _SocialButton(provider: 'Google', child: _GoogleG()),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pushNamed(context, Routes.signUp),
                  child: Text.rich(
                    TextSpan(
                      style: AppText.sans(14),
                      children: [
                        const TextSpan(text: "Don't have an account? "),
                        TextSpan(text: 'Sign up', style: AppText.sans(14, color: AppColors.primary)),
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

  Widget _rememberRow(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: Checkbox(
            value: _remember,
            onChanged: (v) => setState(() => _remember = v ?? false),
            side: BorderSide(color: context.colors.textSecondary),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
        ),
        const SizedBox(width: 8),
        Text('Remember Me ?', style: AppText.sans(12)),
        const Spacer(),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, Routes.forgotPassword),
          child: Text('Forget your Password ?', style: AppText.sans(12, decoration: TextDecoration.underline)),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.provider, required this.child});

  final String provider;
  final Widget child;

  void _explain(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$provider sign-in'),
        content: const Text(
          'Blind Buy keeps accounts on this device only, so sign-in with other services is not available. Please log in with your email and password.',
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _explain(context),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.colors.outline),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _GoogleG extends StatelessWidget {
  const _GoogleG();

  @override
  Widget build(BuildContext context) =>
      Text('G', style: AppText.sans(22, color: Colors.lightBlueAccent, weight: FontWeight.w700));
}
