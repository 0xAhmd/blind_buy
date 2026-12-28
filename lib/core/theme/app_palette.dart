import 'package:flutter/material.dart';

/// The colors that change between dark and light mode.
///
/// Brand colors that stay the same in both modes (gold, red...) live in
/// [AppColors]. Use these with `context.colors.textPrimary`, so a widget
/// rebuilds with the right color when the user switches the theme.
class AppPalette {
  const AppPalette({
    required this.background,
    required this.backdrop,
    required this.card,
    required this.navBar,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.outline,
    required this.divider,
  });

  final Color background; // page background
  final Color backdrop; // plain backdrop of the sign in / sign up pages
  final Color card; // cards and input panels
  final Color navBar; // floating bottom bar
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color outline; // borders of inputs and chips
  final Color divider;

  static const dark = AppPalette(
    background: Color(0xFF111111),
    backdrop: Color(0xFF000000),
    card: Color(0xFF252525),
    navBar: Color(0xF2111111),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFD9D9D9),
    textMuted: Color(0xE5D2D2D2),
    outline: Color(0xFFD9D9D9),
    divider: Color(0x33FFFFFF),
  );

  static const light = AppPalette(
    background: Color(0xFFFAF7F2),
    backdrop: Color(0xFFFFFFFF),
    card: Color(0xFFEFE8DC),
    navBar: Color(0xF2FFFFFF),
    textPrimary: Color(0xFF1A1A1A),
    textSecondary: Color(0xFF4A4A4A),
    textMuted: Color(0xFF6B6558),
    outline: Color(0xFF8A8478),
    divider: Color(0x1F000000),
  );
}

extension PaletteOnContext on BuildContext {
  /// The palette of the current theme: `context.colors.card`.
  AppPalette get colors =>
      Theme.of(this).brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
}
