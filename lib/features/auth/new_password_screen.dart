import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Step 3 of the reset flow: choose a new password.
class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit(ResetArgs args) async {
    final problem = validatePassword(_password.text) ?? validateConfirm(_password.text, _confirm.text);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.resetPassword(email: args.email, code: args.code, newPassword: _password.text);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, Routes.passwordUpdated, (_) => false);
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
    final args = ModalRoute.of(context)!.settings.arguments as ResetArgs;
    return Scaffold(
      backgroundColor: context.colors.backdrop,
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
                AppTextField(
                  controller: _password,
                  label: 'New Password',
                  hint: 'Enter your New Password',
                  obscure: true,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _confirm,
                  label: 'Confirm Password',
                  hint: 'Enter your New Password Again',
                  obscure: true,
                ),
                const Spacer(),
                FormError(_error),
                PrimaryButton(label: _busy ? 'Saving...' : 'Submit', onPressed: _busy ? null : () => _submit(args)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
