import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Permanently deletes the account and everything saved on this device for it.
class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    if (_password.text.isEmpty) {
      setState(() => _error = 'Please enter your password to confirm');
      return;
    }
    final sure = await confirm(
      context,
      title: 'Delete account?',
      message: 'This cannot be undone.',
      action: 'Delete forever',
    );
    if (!sure || !mounted) return;

    final messenger = ScaffoldMessenger.of(context); // still valid after we leave this page
    final navigator = Navigator.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.deleteAccount(_password.text);
      navigator.pushNamedAndRemoveUntil(Routes.signIn, (_) => false);
      messenger.showSnackBar(const SnackBar(content: Text('Your account was deleted')));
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
    return PageScaffold(
      title: 'Delete Account',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FormError(_error),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: _busy ? null : _delete,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                textStyle: AppText.sans(16, weight: FontWeight.w600),
              ),
              child: Text(_busy ? 'Deleting...' : 'Delete my account'),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
        children: [
          SurfaceCard(
            borderColor: AppColors.danger,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: AppColors.danger),
                    const SizedBox(width: 12),
                    Text('This is permanent', style: AppText.sans(16, weight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Deleting your account removes your profile, cart, wishlist, order history, saved addresses and saved cards from this device.',
                  style: AppText.sans(14, color: context.colors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          AppTextField(
            controller: _password,
            label: 'Confirm with your password',
            hint: 'Enter your password',
            obscure: true,
          ),
        ],
      ),
    );
  }
}
