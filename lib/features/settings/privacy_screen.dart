import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Privacy settings: what is stored, notification choice and data clean-up.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  Future<void> _clearWishlist(BuildContext context) async {
    final ok = await confirm(
      context,
      title: 'Clear wishlist?',
      message: 'All saved fragrances will be removed from your wishlist.',
      action: 'Clear',
    );
    if (ok && context.mounted) {
      wishlistController.clearWishlist();
      showSnack(context, 'Wishlist cleared');
    }
  }

  Future<void> _clearOrders(BuildContext context) async {
    final ok = await confirm(
      context,
      title: 'Clear order history?',
      message: 'Your past orders and their tracking will be removed from this device.',
      action: 'Clear',
    );
    if (!ok || !context.mounted) return;
    await ordersController.clearOrders();
    if (context.mounted) showSnack(context, 'Order history cleared');
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Privacy',
      body: ListenableBuilder(
        listenable: Listenable.merge([wishlistController, ordersController, settingsController]),
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.phone_iphone_rounded, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Text('Your data stays on this device', style: AppText.sans(16, weight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Your account, cart, wishlist, orders, addresses and cards are saved only in this app on your phone. Passwords are stored as a salted hash, and only the last 4 digits of a card are kept.',
                      style: AppText.sans(14, color: context.colors.textSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const SectionTitle('Notifications'),
              const SizedBox(height: 12),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: SettingsTile(
                  icon: Icons.notifications_none_rounded,
                  label: 'Push Notifications',
                  trailing: Switch(
                    value: settingsController.pushNotifications,
                    onChanged: settingsController.setPushNotifications,
                    activeTrackColor: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const SectionTitle('Your data'),
              const SizedBox(height: 12),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.favorite_border,
                      label: 'Clear wishlist',
                      value: '${wishlistController.wishlist.length} saved',
                      onTap: wishlistController.wishlist.isEmpty ? null : () => _clearWishlist(context),
                    ),
                    const Divider(height: 16),
                    SettingsTile(
                      icon: Icons.local_shipping_outlined,
                      label: 'Clear order history',
                      value: '${ordersController.orders.length} orders',
                      onTap: ordersController.orders.isEmpty ? null : () => _clearOrders(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    SettingsTile(
                      icon: Icons.gavel_rounded,
                      label: 'Terms of Service',
                      onTap: () => Navigator.pushNamed(context, Routes.terms),
                    ),
                    const Divider(height: 16),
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
          );
        },
      ),
    );
  }
}
