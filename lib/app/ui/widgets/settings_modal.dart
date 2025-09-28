import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/l10n/l10n.dart';

class SettingsModal extends StatelessWidget {
  const SettingsModal({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserProfileController>();
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            l10n.settings,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),

          // Options
          Column(
            children: [
              // Change Languages option
              _buildOption(
                context: context,
                icon: Icons.language,
                title: l10n.changeLanguages,
                onTap: () {
                  Get.back();
                  controller.navigateToLanguageSettings();
                },
              ),

              // Notifications option
              _buildOption(
                context: context,
                icon: Icons.notifications,
                title: l10n.notifications,
                onTap: () {
                  Get.back();
                  controller.navigateToNotifications();
                },
              ),

              // Terms & Conditions option
              _buildOption(
                context: context,
                icon: Icons.description,
                title: l10n.termsAndConditions,
                onTap: () {
                  Get.back();
                  controller.navigateToTermsAndConditions();
                },
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Cancel button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: Get.back<void>,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.error,
                foregroundColor: theme.colorScheme.onError,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                l10n.cancel,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onError,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface,
                borderRadius: const BorderRadius.all(Radius.circular(4)),
              ),
              child: Icon(
                icon,
                size: 16,
                color: theme.colorScheme.surface,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
