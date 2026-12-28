import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_palette.dart';

/// Two font families: a serif for display titles, a sans for everything else.
class AppText {
  AppText._();

  static TextStyle serif(
    double size, {
    Color? color, // null = the theme's text color (white in dark mode, black in light)
    FontWeight weight = FontWeight.w500,
    FontStyle style = FontStyle.normal,
    double? height,
  }) =>
      GoogleFonts.cormorantGaramond(
        fontSize: size,
        color: color,
        fontWeight: weight,
        fontStyle: style,
        height: height,
      );

  static TextStyle sans(
    double size, {
    Color? color, // null = the theme's text color (white in dark mode, black in light)
    FontWeight weight = FontWeight.w400,
    double? height,
    TextDecoration? decoration,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: height,
        decoration: decoration,
        decorationColor: color,
      );

  static TextStyle get pageTitle => serif(30, weight: FontWeight.w600);
  static TextStyle get sectionTitle => sans(16, weight: FontWeight.w600);
  // These three need the context because their colors depend on dark / light mode.
  static TextStyle body(BuildContext context) => sans(14, color: context.colors.textSecondary);
  static TextStyle caption(BuildContext context) => sans(12, color: context.colors.textMuted);
  static TextStyle brand(BuildContext context) =>
      sans(12, color: context.colors.textMuted, weight: FontWeight.w500);
  static TextStyle get productName => sans(16, weight: FontWeight.w500);
  static TextStyle get price => sans(13, color: AppColors.primary, weight: FontWeight.w500);
  static TextStyle get button => sans(16, color: AppColors.onPrimary, weight: FontWeight.w600);
  static TextStyle get link => sans(13, color: AppColors.primary, decoration: TextDecoration.underline);
}
