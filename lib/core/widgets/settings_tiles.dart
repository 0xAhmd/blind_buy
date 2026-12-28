import 'package:flutter/material.dart';

import '../data/theme_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text.dart';

/// Icon in a tinted square + label + optional value / arrow (Profile + Settings rows).
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.trailing,
    this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? AppColors.danger : context.colors.textPrimary;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: destructive ? const Color(0x33E5484D) : const Color(0x33C8860A),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: destructive ? AppColors.danger : AppColors.primary),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(label, style: AppText.sans(14, color: color, weight: FontWeight.w500))),
            if (value != null) Text(value!, style: AppText.caption(context)),
            if (trailing != null)
              trailing!
            else if (onTap != null && !destructive)
              Icon(Icons.chevron_right, size: 22, color: context.colors.textSecondary),
          ],
        ),
      ),
    );
  }
}

/// The "Dark mode" row with a switch. Used in Settings and in Profile.
class DarkModeTile extends StatelessWidget {
  const DarkModeTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) => SettingsTile(
        icon: Icons.dark_mode_outlined,
        label: 'Dark mode',
        trailing: Switch(
          value: themeController.isDark,
          onChanged: themeController.setDark,
          activeTrackColor: AppColors.primary,
        ),
      ),
    );
  }
}
