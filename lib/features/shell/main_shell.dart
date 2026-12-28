import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';
import 'package:blind_buy/features/collections/collections_screen.dart';
import 'package:blind_buy/features/home/home_screen.dart';
import 'package:blind_buy/features/profile/profile_screen.dart';
import 'package:blind_buy/features/search/search_screen.dart';
import 'app_drawer.dart';

/// Holds the 4 tabs and the floating bottom navigation. Tabs keep their state
/// because they live in an IndexedStack.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _select(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      drawer: const AppDrawer(),
      body: Stack(
        children: [
          IndexedStack(
            index: _index,
            children: [
              const HomeScreen(),
              const CollectionsScreen(),
              SearchScreen(onBack: () => _select(0)),
              const ProfileScreen(),
            ],
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: bottomInset + 12,
            child: _FloatingNavBar(currentIndex: _index, onChanged: _select),
          ),
        ],
      ),
    );
  }
}

class _FloatingNavBar extends StatelessWidget {
  const _FloatingNavBar({required this.currentIndex, required this.onChanged});

  final int currentIndex;
  final ValueChanged<int> onChanged;

  static const _items = [
    _TabInfo(Icons.home_rounded, 'Home'),
    _TabInfo(Icons.inventory_2_rounded, 'Collections'),
    _TabInfo(Icons.search, 'Search'),
    _TabInfo(Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: context.colors.navBar,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: context.colors.divider),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < _items.length; i++)
            _NavItem(
              icon: _items[i].icon,
              label: _items[i].label,
              selected: i == currentIndex,
              onTap: () => onChanged(i),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0x33C8860A) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: selected ? AppColors.glassBorder : Colors.transparent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: selected ? AppColors.primary : context.colors.textSecondary),
            if (selected) ...[
              const SizedBox(width: 8),
              Text(label, style: AppText.serif(15, color: AppColors.primary, weight: FontWeight.w700)),
            ],
          ],
        ),
      ),
    );
  }
}

/// The icon and name of one tab in the bottom bar.
class _TabInfo {
  const _TabInfo(this.icon, this.label);

  final IconData icon;
  final String label;
}
