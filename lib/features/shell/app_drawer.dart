import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Side menu opened from the Home menu button.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _go(BuildContext context, String route) {
    Navigator.pop(context); // close the drawer
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 250,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Center(child: UserAvatar(radius: 50)),
              const SizedBox(height: 16),
              ListenableBuilder(
                listenable: authController,
                builder: (context, _) => Column(
                  children: [
                    Center(child: Text(authController.user?.firstName ?? 'Guest', style: AppText.serif(30, weight: FontWeight.w600))),
                    Center(child: Text(authController.user?.email ?? '', style: AppText.caption(context))),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              _DrawerItem(icon: Icons.local_shipping_outlined, label: 'Orders', onTap: () => _go(context, Routes.orders)),
              _DrawerItem(icon: Icons.shopping_cart_outlined, label: 'Cart', onTap: () => _go(context, Routes.cart)),
              _DrawerItem(icon: Icons.storefront_outlined, label: 'Shop', onTap: () => _go(context, Routes.shop)),
              _DrawerItem(icon: Icons.favorite_border, label: 'Wishlist', onTap: () => _go(context, Routes.wishlist)),
              _DrawerItem(icon: Icons.menu_book_outlined, label: 'Learn', onTap: () => _go(context, Routes.learn)),
              _DrawerItem(icon: Icons.settings_outlined, label: 'Settings', onTap: () => _go(context, Routes.settings)),
              const Spacer(),
              _DrawerItem(
                icon: Icons.logout,
                label: 'Logout',
                onTap: () => signOutAndGoToSignIn(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, size: 24),
            const SizedBox(width: 12),
            Text(label, style: AppText.sans(16, weight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
