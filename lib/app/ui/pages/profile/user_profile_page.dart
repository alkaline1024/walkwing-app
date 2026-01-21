import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/ui/widgets/users/badge_selection_modal.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/users/profile_picture_modal.dart';
import 'package:walkwing/app/ui/widgets/users/settings_modal.dart';
import 'package:walkwing/app/ui/widgets/users/tag_edit_modal.dart';
import 'package:walkwing/app/ui/widgets/users/user_avatar.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/l10n/l10n.dart';

class UserProfilePage extends GetView<UserProfileController> {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.profile,
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.refreshProfile,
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
                          _buildUserInfoSection(context),
                          _buildBadgesSection(context),
                          _buildAccountInformationSection(context),
                          _buildSettingsAndLogoutSection(context),
                        ],
                      ),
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
        // Profile Avatar with loading overlay
        Obx(() {
          final isUpdating = controller.isUpdatingProfile.value;
          final userId = controller.currentUserId;

          Widget avatar;
          if (userId != null) {
            avatar = ProfileAvatar(
              userId: userId,
              showEditIndicator: true,
              onTap: isUpdating ? null : _showProfilePictureModal,
            );
          } else {
            // Fallback when user ID is not available
            avatar = GestureDetector(
              onTap: isUpdating ? null : _showProfilePictureModal,
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  LucideIcons.circleUser,
                  size: 42,
                  color: Colors.grey[600],
                ),
              ),
            );
          }

          // Add loading overlay when updating
          if (isUpdating) {
            return Stack(
              children: [
                avatar,
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          return avatar;
        }),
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
                () => GestureDetector(
                  onTap: () async {
                    final result = await _showTagEditModal();
                    if (result == true) {
                      // Tag was updated, refresh will be handled by the modal
                    }
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          controller.tagName.value,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          LucideIcons.pencil,
                          size: 12,
                          color: theme.colorScheme.primary,
                        ),
                      ],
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
    final l10n = context.l10n;
    return SizedBox(
      height: 80,
      child: Obx(() {
        final displayBadges = controller.displayBadges;
        // Create a list of 4 slots, filling with display badges and placeholders
        final badgeSlots = List.generate(4, (index) {
          return index < displayBadges.length ? displayBadges[index] : null;
        });

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: badgeSlots.length,
          itemBuilder: (context, index) {
            final badge = badgeSlots[index];
            final isEmpty = badge == null;

            return GestureDetector(
              onTap: () => _showBadgeSelectionModal(index),
              child: Container(
                width: 80,
                height: 80,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(8),
                  border: isEmpty
                      ? Border.all(
                          color:
                              theme.colorScheme.primary.withValues(alpha: 0.5),
                        )
                      : null,
                ),
                child: Center(
                  child: isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.plus,
                              size: 24,
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.7),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.addBadge,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary
                                    .withValues(alpha: 0.7),
                                fontSize: 8,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        )
                      : _buildBadgeDisplay(badge, theme, l10n),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildBadgeDisplay(
    dynamic badge,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    // For now, show a placeholder with badge info
    // In a real implementation, you would load the actual badge image
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          LucideIcons.trophy,
          size: 32,
          color: Colors.amber,
        ),
        const SizedBox(height: 4),
        Text(
          _getBadgeName(badge, l10n),
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 8,
            color: theme.colorScheme.onSurface,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  String _getBadgeName(dynamic badge, AppLocalizations l10n) {
    try {
      if (badge?.gashaponReward?.gashaponItem?.name != null) {
        final name = badge.gashaponReward.gashaponItem.name;
        if (name is String) {
          return name;
        } else if (name is Map) {
          // If it's a localized object, try to get English or default
          return name['en']?.toString() ??
              name['default']?.toString() ??
              name.values.first?.toString() ??
              l10n.badge;
        }
      }
      return l10n.badge;
    } catch (e) {
      logger.e('Error getting badge name: $e');
      return l10n.badge;
    }
  }

  Widget _buildAccountInformationSection(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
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
                      l10n.totalSteps,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Row(
                      children: [
                        Obx(
                          () => Text(
                            formatInt(controller.totalSteps.value),
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.steps,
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
                    l10n.accountInformation,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      final result = await Get.toNamed(AppRoutes.EDIT_ACCOUNT);
                      if (result == true) {
                        await controller.refreshProfile();
                      }
                    },
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        LucideIcons.pencil,
                        size: 14,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Account details
              Column(
                children: [
                  _buildInfoRow(l10n.name, controller.firstName, context),
                  _buildInfoRow(l10n.surname, controller.lastName, context),
                  _buildInfoRow(l10n.email, controller.email, context),
                  _buildInfoRow(
                    l10n.phoneNumber,
                    controller.phoneNumber,
                    context,
                  ),
                  _buildInfoRow(l10n.gender, controller.gender, context),
                  _buildInfoRow(
                    l10n.birthDate,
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
                    l10n.addressInformation,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      final result = await Get.toNamed(AppRoutes.EDIT_ADDRESS);
                      logger.d('result: $result');
                      if (result == true) {
                        await controller.refreshProfile();
                      }
                    },
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        LucideIcons.pencil,
                        size: 14,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Address details
              Column(
                children: [
                  _buildInfoRow(
                    l10n.addressLine1,
                    controller.addressLine1,
                    context,
                  ),
                  _buildInfoRow(
                    l10n.addressLine2,
                    controller.addressLine2,
                    context,
                  ),
                  _buildInfoRow(l10n.city, controller.city, context),
                  _buildInfoRow(
                    l10n.stateProvince,
                    controller.state,
                    context,
                  ),
                  _buildInfoRow(
                    l10n.zipPostalCode,
                    controller.zipCode,
                    context,
                  ),
                  _buildInfoRow(l10n.country, controller.country, context),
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
    final l10n = context.l10n;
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
                  LucideIcons.settings,
                  color: theme.colorScheme.surface,
                ),
                const SizedBox(width: 16),
                Text(
                  l10n.settings,
                  style: theme.textTheme.bodyLarge?.copyWith(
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
          onTap: _showLogoutModal,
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
                  LucideIcons.logOut,
                  color: theme.colorScheme.onError,
                ),
                const SizedBox(width: 16),
                Text(
                  l10n.logout,
                  style: theme.textTheme.bodyLarge?.copyWith(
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

  void _showLogoutModal() {
    showDialog<bool>(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.logout),
        content: Text(context.l10n.logoutConfirmation),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            ),
            onPressed: Get.back<void>,
            child: Text(
              context.l10n.cancel,
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            ),
            onPressed: () {
              controller.logout();
              Get.back<void>();
            },
            child: Text(
              context.l10n.logout,
              style: TextStyle(color: Theme.of(context).colorScheme.onError),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showTagEditModal() {
    return showDialog<bool>(
      context: Get.context!,
      builder: (context) => const Dialog(
        backgroundColor: Colors.transparent,
        child: TagEditModal(),
      ),
    );
  }

  Future<bool?> _showBadgeSelectionModal(int badgeIndex) {
    return showDialog<bool>(
      context: Get.context!,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: BadgeSelectionModal(badgeIndex: badgeIndex),
      ),
    );
  }
}
