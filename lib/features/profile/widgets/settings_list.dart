import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// The settings shortcuts and Logout.
class SettingsList extends StatelessWidget {
  const SettingsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          SettingsTile(
            icon: Icons.notifications_none_rounded,
            label: 'Notifications',
            onTap: () => Navigator.pushNamed(context, Routes.notifications),
          ),
          const Divider(),
          const DarkModeTile(),
          const Divider(),
          SettingsTile(
            icon: Icons.local_shipping_outlined,
            label: 'Order History',
            onTap: () => Navigator.pushNamed(context, Routes.orders),
          ),
          const Divider(),
          SettingsTile(
            icon: Icons.privacy_tip_outlined,
            label: 'Privacy',
            onTap: () => Navigator.pushNamed(context, Routes.privacy),
          ),
          const Divider(),
          SettingsTile(
            icon: Icons.help_outline,
            label: 'Help and FAQ',
            onTap: () => Navigator.pushNamed(context, Routes.help),
          ),
          const Divider(),
          SettingsTile(
            icon: Icons.logout,
            label: 'Logout',
            destructive: true,
            onTap: () => signOutAndGoToSignIn(context),
          ),
        ],
      ),
    );
  }
}
