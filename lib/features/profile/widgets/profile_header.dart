import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Avatar, name and the edit button.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds when the name changes in Edit Profile.
    return ListenableBuilder(
      listenable: authController,
      builder: (context, _) => Row(
        children: [
          const UserAvatar(radius: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(authController.user?.name ?? 'Guest', style: AppText.serif(24, weight: FontWeight.w600)),
                Text(authController.user?.handle ?? '', style: AppText.serif(14, color: context.colors.textSecondary)),
              ],
            ),
          ),
          SquareIconButton(
            icon: Icons.edit,
            size: 36,
            onTap: () => Navigator.pushNamed(context, Routes.editProfile),
          ),
        ],
      ),
    );
  }
}
