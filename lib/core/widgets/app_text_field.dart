import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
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
  });

  final String hint;
  final IconData? icon;
  final String? label;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextEditingController? controller;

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
      cursorColor: AppColors.primary,
      style: AppText.sans(14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppText.sans(14, color: AppColors.textMuted),
        prefixIcon: icon == null ? null : Icon(icon, color: AppColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: _border(AppColors.outline),
        enabledBorder: _border(AppColors.outline),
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
