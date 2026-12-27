import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Only the dark theme is designed, so this switch is visual for now.
  bool _darkMode = true;

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Settings',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          const _ProfileCard(),
          const SizedBox(height: 24),
          _Section(
            title: 'App',
            tiles: [
              SettingsTile(
                icon: Icons.dark_mode_outlined,
                label: 'Dark mode',
                trailing: _switch(_darkMode, (v) => setState(() => _darkMode = v)),
              ),
              // Saved in the database, so the choice is still there next time.
              ListenableBuilder(
                listenable: settingsController,
                builder: (context, _) => SettingsTile(
                  icon: Icons.notifications_none_rounded,
                  label: 'Push Notifications',
                  trailing: _switch(settingsController.pushNotifications, settingsController.setPushNotifications),
                ),
              ),
              const SettingsTile(icon: Icons.language, label: 'Language', value: 'English'),
            ],
          ),
          const SizedBox(height: 16),
          // Rebuilds so the counts stay right after adding or deleting.
          ListenableBuilder(
            listenable: walletController,
            builder: (context, _) {
              final addressCount = walletController.addresses.length;
              final card = walletController.defaultCard;
              return _Section(
                title: 'Account',
                tiles: [
                  SettingsTile(icon: Icons.password_rounded, label: 'Change Password', onTap: () => Navigator.pushNamed(context, Routes.changePassword)),
                  SettingsTile(
                    icon: Icons.local_shipping_outlined,
                    label: 'Order History',
                    onTap: () => Navigator.pushNamed(context, Routes.orders),
                  ),
                  SettingsTile(
                    icon: Icons.location_on_outlined,
                    label: 'Saved addresses',
                    value: '$addressCount saved ${addressCount == 1 ? 'address' : 'addresses'}',
                    onTap: () => Navigator.pushNamed(context, Routes.addresses),
                  ),
                  SettingsTile(
                    icon: Icons.credit_card,
                    label: 'Payment Methods',
                    value: card == null ? 'None saved' : '•••• ${card.last4}',
                    onTap: () => Navigator.pushNamed(context, Routes.cards),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          _Section(
            title: 'Privacy & Legal',
            tiles: [
              SettingsTile(icon: Icons.privacy_tip_outlined, label: 'Privacy Settings', onTap: () => Navigator.pushNamed(context, Routes.privacy)),
              SettingsTile(icon: Icons.gavel_rounded, label: 'Terms of Service', onTap: () => Navigator.pushNamed(context, Routes.terms)),
              SettingsTile(icon: Icons.help_outline, label: 'Help & FAQ', onTap: () => Navigator.pushNamed(context, Routes.help)),
            ],
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                SettingsTile(
                  icon: Icons.logout,
                  label: 'Sign Out',
                  trailing: const SizedBox.shrink(),
                  onTap: () => signOutAndGoToSignIn(context),
                ),
                const Divider(height: 24),
                SettingsTile(
                  icon: Icons.delete_outline_rounded,
                  label: 'Delete Account',
                  destructive: true,
                  onTap: () => Navigator.pushNamed(context, Routes.deleteAccount),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _switch(bool value, ValueChanged<bool> onChanged) {
    return Switch(value: value, onChanged: onChanged, activeTrackColor: AppColors.primary);
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    // Rebuilds when the name changes in Edit Profile.
    return ListenableBuilder(
      listenable: authController,
      builder: (context, _) => SurfaceCard(
        child: Row(
          children: [
            const UserAvatar(radius: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(authController.user?.name ?? 'Guest', style: AppText.serif(24, weight: FontWeight.w600)),
                  Text(authController.user?.handle ?? '', style: AppText.serif(14, color: AppColors.textSecondary)),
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
      ),
    );
  }
}

/// Card with a small title, then rows separated by dividers.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.tiles});

  final String title;
  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(title, style: AppText.sans(13, color: AppColors.textMuted, weight: FontWeight.w600)),
          ),
          for (final tile in tiles) ...[const Divider(height: 16), tile],
        ],
      ),
    );
  }
}
