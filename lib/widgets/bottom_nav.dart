import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: AppColors.ink300.withOpacity(0.4))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: FontAwesomeIcons.house,
                label: 'Home',
                tab: AppTab.home,
                isActive: state.currentTab == AppTab.home,
                onTap: () => state.setTab(AppTab.home),
              ),
              _NavItem(
                icon: FontAwesomeIcons.magnifyingGlass,
                label: 'Search',
                tab: AppTab.search,
                isActive: state.currentTab == AppTab.search,
                onTap: () => state.setTab(AppTab.search),
              ),
              const SizedBox(width: 48),
              _NavItem(
                icon: FontAwesomeIcons.commentDots,
                label: 'Chats',
                tab: AppTab.chats,
                isActive: state.currentTab == AppTab.chats,
                onTap: () => state.setTab(AppTab.chats),
                showBadge: true,
              ),
              _NavItem(
                icon: FontAwesomeIcons.user,
                label: 'Profile',
                tab: AppTab.profile,
                isActive: state.currentTab == AppTab.profile,
                onTap: () => state.setTab(AppTab.profile),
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
  final String label;
  final AppTab tab;
  final bool isActive;
  final VoidCallback onTap;
  final bool showBadge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.tab,
    required this.isActive,
    required this.onTap,
    this.showBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              FaIcon(icon, size: 18, color: isActive ? AppColors.brand : AppColors.ink500),
              if (showBadge)
                Positioned(top: -2, right: -6, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.alert, shape: BoxShape.circle))),
            ],
          ),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: isActive ? AppColors.brand : AppColors.ink500)),
        ],
      ),
    );
  }
}
