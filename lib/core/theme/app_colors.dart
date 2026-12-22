import 'package:flutter/material.dart';

/// Colors taken from the Figma variables (Primary, Surface, secondary, white, sub title).
class AppColors {
  AppColors._();

  static const primary = Color(0xFFC8860A); // gold
  static const onPrimary = Color(0xFF111111);
  static const background = Color(0xFF111111); // Figma "Surface"
  static const black = Color(0xFF000000);
  static const card = Color(0xFF252525); // Figma "secondary"

  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFD9D9D9); // Figma "white"
  static const textMuted = Color(0xE5D2D2D2); // Figma "sub title"

  static const outline = Color(0xFFD9D9D9);
  static const divider = Color(0x33FFFFFF);
  static const danger = Color(0xFFE5484D);

  // Gold-tinted "glass" cards
  static const glassStart = Color(0x40C8860A);
  static const glassEnd = Color(0x14C8860A);
  static const glassBorder = Color(0x4DC8860A);

  // Scent bars
  static const aquatic = Color(0xFF19D3DA);
  static const fresh = Color(0xFF2DF2A3);
  static const woody = Color(0xFF7A5A10);
}
