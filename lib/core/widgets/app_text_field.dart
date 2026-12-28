import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text.dart';

/// Outlined input used across auth screens. Pass [label] for the "label above" variant.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.hint,
    this.icon,
    this.label,
    this.obscure = false,
    this.keyboardType,
    this.controller,
    this.inputFormatters,
  });

  final String hint;
  final IconData? icon;
  final String? label;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color),
      );

  @override
  Widget build(BuildContext context) {
    final field = TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      cursorColor: AppColors.primary,
      style: AppText.sans(14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppText.sans(14, color: context.colors.textMuted),
        prefixIcon: icon == null ? null : Icon(icon, color: context.colors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: _border(context.colors.outline),
        enabledBorder: _border(context.colors.outline),
        focusedBorder: _border(AppColors.primary),
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label!, style: AppText.sans(14, weight: FontWeight.w500)),
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}

/// Red message shown above a form button. Shows nothing when [message] is null.
class FormError extends StatelessWidget {
  const FormError(this.message, {super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, size: 16, color: AppColors.danger),
          const SizedBox(width: 8),
          Expanded(child: Text(message!, style: AppText.sans(13, color: AppColors.danger))),
        ],
      ),
    );
  }
}
