import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Change the password while signed in (the current password is required).
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final problem = _current.text.isEmpty
        ? 'Please enter your current password'
        : validatePassword(_new.text) ??
            validateConfirm(_new.text, _confirm.text) ??
            (_new.text == _current.text ? 'Choose a password different from the current one' : null);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.changePassword(currentPassword: _current.text, newPassword: _new.text);
      if (!mounted) return;
      showSnack(context, 'Password changed');
      Navigator.pop(context);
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
      title: 'Change Password',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FormError(_error),
          PrimaryButton(label: _busy ? 'Saving...' : 'Change password', onPressed: _busy ? null : _save),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
        children: [
          AppTextField(
            controller: _current,
            label: 'Current password',
            hint: 'Enter your current password',
            obscure: true,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _new,
            label: 'New password',
            hint: 'At least 6 characters',
            obscure: true,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _confirm,
            label: 'Confirm new password',
            hint: 'Repeat the new password',
            obscure: true,
          ),
        ],
      ),
    );
  }
}
