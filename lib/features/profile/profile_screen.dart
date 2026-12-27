import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: [
          const _ProfileHeader(),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(child: StatTile(value: '44', label: 'Owned')),
              SizedBox(width: 16),
              Expanded(child: StatTile(value: '24', label: 'Wishlist')),
              SizedBox(width: 16),
              Expanded(child: StatTile(value: '24', label: 'Reviews')),
            ],
          ),
          const SizedBox(height: 24),
          const SectionTitle('Nose Profile'),
          const SizedBox(height: 16),
          const _NoseProfileCard(),
          const SizedBox(height: 24),
          const SectionTitle('My Preferences'),
          const SizedBox(height: 16),
          const _Preferences(),
          const SizedBox(height: 24),
          const SectionTitle('Settings'),
          const SizedBox(height: 16),
          _SettingsList(),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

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
    );
  }
}

class _NoseProfileCard extends StatelessWidget {
  const _NoseProfileCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Scent Preferences Breakdown', style: AppText.sans(14, weight: FontWeight.w500)),
          const SizedBox(height: 16),
          const PreferenceBar(label: 'Aquatic', value: 0.8, color: AppColors.aquatic),
          const SizedBox(height: 12),
          const PreferenceBar(label: 'Fresh', value: 0.6, color: AppColors.fresh),
          const SizedBox(height: 12),
          const PreferenceBar(label: 'Sweet', value: 0.5, color: AppColors.primary),
          const SizedBox(height: 12),
          const PreferenceBar(label: 'Woody', value: 0.3, color: AppColors.woody),
        ],
      ),
    );
  }
}

class _Preferences extends StatelessWidget {
  const _Preferences();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _PreferenceTile(title: 'Favorite Season', value: 'Fall', hint: 'Tap to change')),
              SizedBox(width: 16),
              Expanded(child: _PreferenceTile(title: 'Budget', value: '\$100–\$500', hint: 'Tap to change')),
            ],
          ),
        ),
        SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _PreferenceTile(title: 'Longevity', value: 'Long', progress: 0.7)),
              SizedBox(width: 16),
              Expanded(child: _PreferenceTile(title: 'Projection', value: 'Heavy', progress: 0.85)),
            ],
          ),
        ),
      ],
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({required this.title, required this.value, this.hint, this.progress});

  final String title;
  final String value;
  final String? hint;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.sans(13, weight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(value, style: AppText.serif(22, weight: FontWeight.w600)),
          if (hint != null) ...[
            const SizedBox(height: 8),
            Text(hint!, style: AppText.sans(12, color: AppColors.textMuted)),
          ],
          if (progress != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                color: AppColors.primary,
                backgroundColor: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SettingsList extends StatelessWidget {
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
          SettingsTile(
            icon: Icons.dark_mode_outlined,
            label: 'Dark Mode',
            onTap: () => Navigator.pushNamed(context, Routes.settings),
          ),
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
