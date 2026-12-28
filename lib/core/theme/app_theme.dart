import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_text.dart';

/// Builds the whole app theme for dark or light mode.
ThemeData buildAppTheme(Brightness brightness) {
  final palette = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
  final base = ThemeData(brightness: brightness, useMaterial3: true);

  return base.copyWith(
    scaffoldBackgroundColor: palette.background,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.primary,
      onSecondary: AppColors.onPrimary,
      error: AppColors.danger,
      onError: Colors.white,
      surface: palette.background,
      onSurface: palette.textPrimary,
      surfaceContainerHigh: palette.card, // dialogs
    ),
    textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
      bodyColor: palette.textPrimary,
      displayColor: palette.textPrimary,
    ),
    dividerTheme: DividerThemeData(color: palette.divider, thickness: 1, space: 1),
    drawerTheme: DrawerThemeData(backgroundColor: palette.background),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: palette.card,
      contentTextStyle: AppText.sans(14, color: palette.textPrimary),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

/// Shows [child] in the dark theme even when the app is in light mode.
/// Used for the splash and onboarding screens, which sit on dark photos.
class AlwaysDark extends StatelessWidget {
  const AlwaysDark({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Theme(data: buildAppTheme(Brightness.dark), child: child);
  }
}
