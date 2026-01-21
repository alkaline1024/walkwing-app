import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';

class ProfilePictureModal extends StatelessWidget {
  const ProfilePictureModal({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserProfileController>();
    final theme = Theme.of(context);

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
            'Edit Profile Picture',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),

          // Options
          Column(
            children: [
              // Open camera option
              _buildOption(
                context: context,
                icon: LucideIcons.camera,
                title: 'Open camera',
                onTap: () {
                  Get.back();
                  controller.pickImageFromCamera();
                },
              ),

              // Select from device option
              _buildOption(
                context: context,
                icon: LucideIcons.image,
                title: 'Select profile picture from device',
                onTap: () {
                  Get.back();
                  controller.pickImageFromGallery();
                },
              ),

              // Delete option
              _buildOption(
                context: context,
                icon: LucideIcons.delete,
                title: 'Delete profile picture',
                onTap: () {
                  Get.back();
                  controller.deleteProfilePicture();
                },
                isDestructive: true,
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
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                'Cancel',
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
    bool isDestructive = false,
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
                color: isDestructive
                    ? theme.colorScheme.error
                    : theme.colorScheme.surface,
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
