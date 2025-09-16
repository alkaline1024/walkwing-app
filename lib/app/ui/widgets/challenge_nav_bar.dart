import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';

class ChallengeBottomNavBar extends StatelessWidget {
  const ChallengeBottomNavBar({
    required this.challenge,
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;
  final ChallengeModel challenge;

  void routeTo(String route) {
    if (Get.currentRoute == route) return;
    if (route == AppRoutes.HOME) {
      Get.offAllNamed(route);
    } else {
      Get.offNamed(route, arguments: challenge);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavBarItem(
                icon: Icons.home,
                label: 'Home',
                active: currentIndex == 0,
                onTap: () => routeTo(AppRoutes.HOME),
              ),
              _NavBarItem(
                icon: Icons.info_outline,
                label: 'Detail',
                active: currentIndex == 1,
                onTap: () => routeTo(AppRoutes.CHALLENGE_DETAIL),
              ),
              _NavBarItem(
                icon: Icons.emoji_events_outlined,
                label: 'Leaderboard',
                active: currentIndex == 2,
                onTap: () => routeTo(AppRoutes.CHALLENGE_LEADERBOARD),
              ),
              _NavBarItem(
                icon: Icons.confirmation_num,
                label: 'Gashapons',
                active: currentIndex == 3,
                onTap: () => routeTo(AppRoutes.CHALLENGE_GASHAPON),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _BottomButton(),
        ],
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

class _BottomButton extends StatelessWidget {
  const _BottomButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: context.theme.colorScheme.primary,
          foregroundColor: context.theme.colorScheme.surface,
          padding: const EdgeInsets.symmetric(
            vertical: 6,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'Join',
          style: context.theme.textTheme.titleLarge?.copyWith(
            color: context.theme.colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
