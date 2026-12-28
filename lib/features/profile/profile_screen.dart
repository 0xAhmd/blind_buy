import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';
import 'widgets/nose_profile_card.dart';
import 'widgets/preferences_grid.dart';
import 'widgets/profile_header.dart';
import 'widgets/settings_list.dart';

/// The Profile tab.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: const [
          ProfileHeader(),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: StatTile(value: '44', label: 'Owned')),
              SizedBox(width: 16),
              Expanded(child: StatTile(value: '24', label: 'Wishlist')),
              SizedBox(width: 16),
              Expanded(child: StatTile(value: '24', label: 'Reviews')),
            ],
          ),
          SizedBox(height: 24),
          SectionTitle('Nose Profile'),
          SizedBox(height: 16),
          NoseProfileCard(),
          SizedBox(height: 24),
          SectionTitle('My Preferences'),
          SizedBox(height: 16),
          PreferencesGrid(),
          SizedBox(height: 24),
          SectionTitle('Settings'),
          SizedBox(height: 16),
          SettingsList(),
        ],
      ),
    );
  }
}
