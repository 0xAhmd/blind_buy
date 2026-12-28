import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Menu button, app name, notifications and avatar.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SquareIconButton(
          icon: Icons.menu,
          size: 36,
          onTap: () => Scaffold.of(context).openDrawer(),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  style: AppText.serif(32, weight: FontWeight.w600),
                  children: const [
                    TextSpan(text: 'Blind '),
                    TextSpan(text: 'Buy', style: TextStyle(color: AppColors.primary)),
                  ],
                ),
              ),
              Text(
                'Discover your obsession',
                style: AppText.serif(14, style: FontStyle.italic, color: context.colors.textSecondary),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => Navigator.pushNamed(context, Routes.notifications),
          icon: const Icon(Icons.notifications_none_rounded, size: 26),
        ),
        const UserAvatar(radius: 20),
      ],
    );
  }
}
