import 'dart:async';

import 'package:flutter/material.dart';

import '../data/theme_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text.dart';
import 'glass_card.dart';

/// Big serif number on a glass tile with a label underneath (Owned / Wishlist / Tried).
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.value, required this.label, this.valueSize = 26});

  final String value;
  final String label;
  final double valueSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 79,
          child: GlassCard(
            radius: 20,
            padding: EdgeInsets.zero,
            child: Center(child: Text(value, style: AppText.serif(valueSize))),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: AppText.serif(16, color: context.colors.textMuted)),
      ],
    );
  }
}

/// Gold pill used for order status ("Shipped") and address labels ("Home").
class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0x33C8860A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(label, style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w600)),
    );
  }
}

/// Rounded chip for scent notes ("citrus", "Grapefruit").
class NoteChip extends StatelessWidget {
  const NoteChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [AppColors.glassStart, AppColors.glassEnd]),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Text(label, style: AppText.sans(13)),
    );
  }
}

/// Thin progress bar with a label (accords, nose profile, longevity).
class PreferenceBar extends StatelessWidget {
  const PreferenceBar({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    this.showPercent = true,
  });

  final String label;
  final double value; // 0..1
  final Color color;
  final bool showPercent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 64, child: Text(label, style: AppText.sans(14))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 4,
              color: color,
              backgroundColor: context.colors.outline,
            ),
          ),
        ),
        if (showPercent)
          SizedBox(
            width: 42,
            child: Text('${(value * 100).round()}%', textAlign: TextAlign.right, style: AppText.sans(12)),
          ),
      ],
    );
  }
}

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, this.radius = 20});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: context.colors.card,
      child: Icon(Icons.person_rounded, size: radius, color: context.colors.textSecondary),
    );
  }
}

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

/// Rebuilds its child every few seconds. Order status depends on the clock,
/// so Orders and Track Package use this to update while you watch.
class PeriodicRebuild extends StatefulWidget {
  const PeriodicRebuild({super.key, required this.builder, this.seconds = 5});

  final WidgetBuilder builder;
  final int seconds;

  @override
  State<PeriodicRebuild> createState() => _PeriodicRebuildState();
}

class _PeriodicRebuildState extends State<PeriodicRebuild> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: widget.seconds), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

/// Small coloured text button, used for Edit / Delete / Set as default.
class TextAction extends StatelessWidget {
  const TextAction(this.label, {super.key, required this.onTap, this.color});

  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(label, style: AppText.sans(13, color: color ?? AppColors.primary, weight: FontWeight.w600)),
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
