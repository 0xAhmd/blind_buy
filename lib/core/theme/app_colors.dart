import 'package:flutter/material.dart';

/// Brand colors that look the same in dark and light mode.
/// (Colors that change with the theme are in `app_palette.dart`.)
class AppColors {
  AppColors._();

  static const primary = Color(0xFFC8860A); // gold
  static const onPrimary = Color(0xFF111111); // text on gold buttons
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
