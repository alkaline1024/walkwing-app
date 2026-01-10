import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';

class BadgeSelectionModal extends StatefulWidget {
  const BadgeSelectionModal({
    required this.badgeIndex,
    super.key,
  });

  final int badgeIndex;

  @override
  State<BadgeSelectionModal> createState() => _BadgeSelectionModalState();
}

class _BadgeSelectionModalState extends State<BadgeSelectionModal> {
  final UserProfileController controller = Get.find<UserProfileController>();
  late ScrollController _scrollController;

  // Currently selected badge for the specific slot
  UserGashaponRewardPublicView? currentSelectedBadge;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    _initializeSelectedBadge();
    _loadAvailableBadges();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _initializeSelectedBadge() {
    // Initialize with current badge at the specified index
    final displayBadges = controller.displayBadges;
    if (widget.badgeIndex < displayBadges.length) {
      currentSelectedBadge = displayBadges[widget.badgeIndex];
    }
  }

  Future<void> _loadAvailableBadges() async {
    await controller.loadAvailableBadges(refresh: true);
  }

  void _onScroll() {
    if (!controller.hasMoreBadges.value || controller.isLoadingBadges.value) {
      return;
    }
    if (!_scrollController.hasClients) return;

    try {
      final position = _scrollController.position;
      if (_scrollController.offset >= position.maxScrollExtent - 200 &&
          !position.outOfRange) {
        controller.loadMoreBadges();
      }
    } catch (_) {
      // Ignore if position not ready
    }
  }

  void _onBadgeSelected(UserGashaponRewardPublicView? badge) {
    setState(() {
      currentSelectedBadge = badge;
    });
  }

  void _showBadgeSelectionBottomSheet() {
    final availableBadges = controller.availableBadges;
    if (availableBadges.isEmpty) return;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Select Badge',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              // None option
              ListTile(
                title: Text(
                  'None',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: currentSelectedBadge == null
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
                trailing: currentSelectedBadge == null
                    ? Icon(
                        LucideIcons.check,
                        color: theme.colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  _onBadgeSelected(null);
                  Navigator.of(context).pop();
                },
              ),
              // Available badges with pagination
              Flexible(
                child: Obx(() {
                  final availableBadges = controller.availableBadges;
                  final isLoading = controller.isLoadingBadges.value;
                  final hasMore = controller.hasMoreBadges.value;

                  return RefreshIndicator(
                    onRefresh: () async {
                      await controller.refreshBadges();
                    },
                    child: ListView.builder(
                      controller: _scrollController,
                      shrinkWrap: true,
                      itemCount: availableBadges.length + (hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        // Loading indicator at the bottom
                        if (index == availableBadges.length) {
                          return Container(
                            padding: const EdgeInsets.all(16),
                            alignment: Alignment.center,
                            child: isLoading
                                ? SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        theme.colorScheme.primary,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          );
                        }

                        final badge = availableBadges[index];
                        final isSelected = currentSelectedBadge?.id == badge.id;

                        return ListTile(
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              LucideIcons.trophy,
                              color: theme.colorScheme.secondary,
                              size: 20,
                            ),
                          ),
                          title: Text(
                            _getBadgeName(badge),
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurface,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                          trailing: isSelected
                              ? Icon(
                                  LucideIcons.check,
                                  color: theme.colorScheme.primary,
                                )
                              : null,
                          onTap: () {
                            _onBadgeSelected(badge);
                            Navigator.of(context).pop();
                          },
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _onSave() async {
    // Create a copy of current display badges
    final displayBadges =
        List<UserGashaponRewardPublicView?>.from(controller.displayBadges);

    // Ensure the list is exactly 4 elements
    while (displayBadges.length < 4) {
      displayBadges.add(null);
    }

    // Update the badge at the specified index
    displayBadges[widget.badgeIndex] = currentSelectedBadge;

    // Get IDs of non-null badges
    final badgeIds = displayBadges
        .where((badge) => badge != null)
        .map((badge) => badge!.id)
        .toList();

    final success = await controller.updateDisplayBadges(badgeIds);
    if (success && mounted) {
      Navigator.of(context).pop(true);
    }
  }

  void _onCancel() {
    Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            'Select Available Badge',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 32),

          // Badge Selection Input
          GestureDetector(
            onTap: _showBadgeSelectionBottomSheet,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outline),
                borderRadius: BorderRadius.circular(4),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  // Left Content
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        currentSelectedBadge != null
                            ? _getBadgeName(currentSelectedBadge!)
                            : 'Badge Name',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: currentSelectedBadge != null
                              ? theme.colorScheme.onSurface
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.6),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  // Chevron Icon
                  Icon(
                    LucideIcons.chevronDown,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Badge Preview - Single badge being edited
          Column(
            children: [
              Text(
                'Badge ${widget.badgeIndex + 1} Preview',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border:
                      Border.all(color: theme.colorScheme.primary, width: 2),
                ),
                child: currentSelectedBadge != null
                    ? _buildBadgeImage(currentSelectedBadge!)
                    : _buildPlaceholder(),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Buttons
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Save Button
              Obx(
                () => GestureDetector(
                  onTap: controller.isUpdatingProfile.value ? null : _onSave,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: controller.isUpdatingProfile.value
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  theme.colorScheme.onPrimary,
                                ),
                              ),
                            )
                          : Text(
                              'Save',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.onPrimary,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),

              // Cancel Button
              GestureDetector(
                onTap: _onCancel,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.colorScheme.outline),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      'Cancel',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeImage(UserGashaponRewardPublicView badge) {
    final theme = Theme.of(context);
    // For now, show a placeholder with badge name
    // In a real implementation, you would load the actual badge image
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.trophy,
              color: theme.colorScheme.secondary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              _getBadgeName(badge),
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 8,
                color: theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.plus,
              color: theme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              'Empty',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 10,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getBadgeName(UserGashaponRewardPublicView badge) {
    // Try to get the badge name from gashaponReward.gashaponItem.name
    try {
      final name = badge.gashaponReward.gashaponItem.name;
      if (name is String) {
        return name;
      } else if (name is Map) {
        // If it's a localized object, try to get English or default
        return name['en']?.toString() ??
            name['default']?.toString() ??
            name.values.first?.toString() ??
            'Badge';
      }
      return 'Badge';
    } catch (e) {
      logger.e('Error getting badge name: $e');
      return 'Badge';
    }
  }
}
