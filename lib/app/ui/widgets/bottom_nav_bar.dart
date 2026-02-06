import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/l10n/l10n.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, this.currentIndex = 0, this.onTap});

  final int currentIndex;
  final ValueChanged<int>? onTap;

  void routeTo(String route) {
    if (Get.currentRoute == route) return;
    Get.offAllNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavBarItem(
              icon: LucideIcons.house,
              label: l10n.home,
              active: currentIndex == 0,
              onTap: () => routeTo(AppRoutes.HOME),
            ),
            _NavBarItem(
              icon: LucideIcons.trophy,
              label: l10n.campaigns,
              active: currentIndex == 1,
              onTap: () => routeTo(AppRoutes.CAMPAIGN),
            ),
            _NavBarItem(
              icon: LucideIcons.swords,
              label: l10n.challenges,
              active: currentIndex == 2,
              onTap: () => routeTo(AppRoutes.CHALLENGE),
            ),
            _NavBarItem(
              icon: LucideIcons.ticket,
              label: l10n.gashapons,
              active: currentIndex == 3,
              onTap: () => routeTo(AppRoutes.GASHAPON_MACHINES),
            ),
            _NavBarItem(
              icon: LucideIcons.store,
              label: l10n.shops,
              active: currentIndex == 4,
              onTap: () => routeTo(AppRoutes.SHOP),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: active
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: active ? Colors.black : Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color:
                  active ? Theme.of(context).colorScheme.primary : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
