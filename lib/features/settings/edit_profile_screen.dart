import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Change the name and email of the signed-in user.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _name = TextEditingController(text: authController.user?.name ?? '');
  late final _email = TextEditingController(text: authController.user?.email ?? '');
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final problem = validateName(_name.text) ?? validateEmail(_email.text);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.updateProfile(name: _name.text, email: _email.text);
      if (!mounted) return;
      showSnack(context, 'Profile updated');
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
      title: 'Edit Profile',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FormError(_error),
          PrimaryButton(label: _busy ? 'Saving...' : 'Save changes', onPressed: _busy ? null : _save),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
        children: [
          const Center(child: UserAvatar(radius: 48)),
          const SizedBox(height: 32),
          AppTextField(controller: _name, label: 'Full name', hint: 'Your name', icon: Icons.person_rounded),
          const SizedBox(height: 16),
          AppTextField(
            controller: _email,
            label: 'Email',
            hint: 'Your email',
            icon: Icons.email_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
        ],
      ),
    );
  }
}
