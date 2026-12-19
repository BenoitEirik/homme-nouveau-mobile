import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/theme.dart';

enum MainTab { articles, thematics, bimensuel, bookmarks }

class AppBottomNavigation extends StatelessWidget {
  final MainTab currentTab;
  final ValueChanged<MainTab> onTabSelected;

  const AppBottomNavigation({
    super.key,
    required this.currentTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home,
                label: 'Articles',
                isSelected: currentTab == MainTab.articles,
                onTap: () => onTabSelected(MainTab.articles),
              ),
              _NavItem(
                icon: Icons.menu_book_outlined,
                activeIcon: Icons.menu_book,
                label: 'Thématiques',
                isSelected: currentTab == MainTab.thematics,
                onTap: () => onTabSelected(MainTab.thematics),
              ),
              _NavItem(
                icon: Icons.newspaper_outlined,
                activeIcon: Icons.newspaper,
                label: 'Bimensuel',
                isSelected: currentTab == MainTab.bimensuel,
                onTap: () => onTabSelected(MainTab.bimensuel),
              ),
              _NavItem(
                icon: Icons.bookmark_outline,
                activeIcon: Icons.bookmark,
                label: 'Marque-pages',
                isSelected: currentTab == MainTab.bookmarks,
                onTap: () => onTabSelected(MainTab.bookmarks),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.textMuted;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? activeIcon : icon,
            color: color,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
