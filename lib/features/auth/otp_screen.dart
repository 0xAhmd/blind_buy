import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:blind_buy/core/core.dart';

/// Step 2 of the reset flow: 5-digit code. The email arrives as the route argument.
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _length = 5;

  final _controllers = List.generate(_length, (_) => TextEditingController());
  final _focusNodes = List.generate(_length, (_) => FocusNode());
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _code => _controllers.map((c) => c.text).join();

  /// Moves forward after a digit, back after a delete.
  void _onDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < _length - 1) _focusNodes[index + 1].requestFocus();
    if (value.isEmpty && index > 0) _focusNodes[index - 1].requestFocus();
  }

  Future<void> _submit(String email) async {
    if (_code.length < _length) {
      setState(() => _error = 'Please enter the 5-digit code');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await authController.verifyResetCode(email: email, code: _code);
      if (!mounted) return;
      setState(() => _busy = false);
      Navigator.pushNamed(context, Routes.newPassword, arguments: ResetArgs(email: email, code: _code));
    } on AuthException catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = e.message;
      });
    }
  }

  Future<void> _resend(String email) async {
    final code = await authController.requestPasswordReset(email);
    if (!mounted) return;
    showSnack(context, 'Demo code: $code', duration: const Duration(seconds: 30));
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      backgroundColor: context.colors.backdrop,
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
                        text: email,
                        style: AppText.sans(14, color: AppColors.primary, decoration: TextDecoration.underline),
                      ),
                      const TextSpan(text: '. Enter the OTP code below to verify'),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < _length; i++)
                      _OtpBox(
                        controller: _controllers[i],
                        focusNode: _focusNodes[i],
                        onChanged: (value) => _onDigitChanged(i, value),
                      ),
                  ],
                ),
                const SizedBox(height: 32),
                Center(child: Text("Didn't receive the code?", style: AppText.sans(16))),
                const SizedBox(height: 8),
                Center(
                  child: GestureDetector(
                    onTap: () => _resend(email),
                    child: Text('Resend Code', style: AppText.sans(13, decoration: TextDecoration.underline)),
                  ),
                ),
                const SizedBox(height: 32),
                FormError(_error),
                PrimaryButton(label: _busy ? 'Checking...' : 'Submit', onPressed: _busy ? null : () => _submit(email)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  const _OtpBox({required this.controller, required this.focusNode, required this.onChanged});

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      height: 60,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        cursorColor: AppColors.primary,
        style: AppText.sans(22, weight: FontWeight.w600),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onChanged,
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: context.colors.card,
          contentPadding: EdgeInsets.zero,
          border: _border(AppColors.primary),
          enabledBorder: _border(AppColors.primary),
          focusedBorder: _border(context.colors.textPrimary),
        ),
      ),
    );
  }

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color),
      );
}
