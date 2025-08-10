import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/profile_picture_modal.dart';
import 'package:walkwing/app/ui/widgets/settings_modal.dart';
import 'package:walkwing/app/ui/widgets/user_avatar.dart';

class UserProfilePage extends GetView<UserProfileController> {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MainLayout(
      title: 'Profile',
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Column(
                      spacing: 24,
                      children: [
                        // Section 1: User Info (Avatar, Username, Tag)
                        _buildUserInfoSection(context),

                        // Section 2: Badges (Horizontal Scroll)
                        _buildBadgesSection(context),

                        // Section 3: Account Information
                        _buildAccountInformationSection(context),

                        // Section 4: Settings and Logout
                        _buildSettingsAndLogoutSection(context),
                      ],
                    ),
                  ),
                ),
              ),
              const BottomNavBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserInfoSection(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        // Profile Avatar
        Builder(
          builder: (context) {
            final userId = controller.currentUserId;
            if (userId != null) {
              return ProfileAvatar(
                userId: userId,
                showEditIndicator: true,
                onTap: _showProfilePictureModal,
              );
            } else {
              // Fallback when user ID is not available
              return GestureDetector(
                onTap: _showProfilePictureModal,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.account_circle,
                    size: 42,
                    color: Colors.grey[600],
                  ),
                ),
              );
            }
          },
        ),
        const SizedBox(width: 8),

        // Username and Tag
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Text(
                  controller.username.value,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Obx(
                () => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    controller.tagName.value,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadgesSection(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 80,
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.badges.length,
          itemBuilder: (context, index) {
            return Container(
              width: 80,
              height: 80,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: theme.cardTheme.color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Icon(
                  Icons.emoji_events,
                  size: 40,
                  color: theme.colorScheme.secondary,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAccountInformationSection(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        // Total Steps Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Steps',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Row(
                      children: [
                        Obx(
                          () => Text(
                            controller.totalSteps.value.toString(),
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Steps',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Account Information Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              // Header with title and edit button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Account Information',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      Icons.edit,
                      size: 14,
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Account details
              Column(
                children: [
                  _buildInfoRow('Name', controller.firstName, context),
                  _buildInfoRow('Surname', controller.lastName, context),
                  _buildInfoRow('Email', controller.email, context),
                  _buildInfoRow(
                    'Phone Number',
                    controller.phoneNumber,
                    context,
                  ),
                  _buildInfoRow('Gender', controller.gender, context),
                  _buildInfoRow(
                    'Birth Date',
                    controller.birthDate,
                    context,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Address Information Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              // Header with title and edit button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Address Information',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      Icons.edit,
                      size: 14,
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Address details
              Column(
                children: [
                  _buildInfoRow(
                    'Address Line 1',
                    controller.addressLine1,
                    context,
                  ),
                  _buildInfoRow(
                    'Address Line 2',
                    controller.addressLine2,
                    context,
                  ),
                  _buildInfoRow('City', controller.city, context),
                  _buildInfoRow(
                    'State / Province',
                    controller.state,
                    context,
                  ),
                  _buildInfoRow(
                    'Zip / Postal Code',
                    controller.zipCode,
                    context,
                  ),
                  _buildInfoRow('Country', controller.country, context),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsAndLogoutSection(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        // Settings Button
        GestureDetector(
          onTap: _showSettingsModal,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              border: Border.all(color: theme.colorScheme.surface),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.settings,
                  color: theme.colorScheme.surface,
                ),
                const SizedBox(width: 16),
                Text(
                  'Settings',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.surface,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Logout Button
        GestureDetector(
          onTap: controller.logout,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.grey2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.logout,
                  color: theme.colorScheme.onError,
                ),
                const SizedBox(width: 16),
                Text(
                  'Logout',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.onError,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, RxString value, BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Obx(
              () => Text(
                value.value,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProfilePictureModal() {
    showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const ProfilePictureModal(),
    );
  }

  void _showSettingsModal() {
    showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SettingsModal(),
    );
  }
}
