import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/expire_countdown.dart';
import 'package:walkwing/app/ui/widgets/how_it_works_dialog.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class BackpackPage extends GetView<BackpackController> {
  const BackpackPage({super.key});

  /// Show "How it works" dialog
  void showHowItWorksDialog() {
    Get.dialog(
      const HowItWorksDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.backpack,
      child: Column(
        children: [
          // Search and Filters
          _buildSearchAndFilters(context),

          // Items List
          Expanded(
            child: Obx(
              () {
                if (controller.selectedBackpackItemType.value == 'Shop Item') {
                  return _buildShopItemsList(context);
                } else {
                  return _buildGashaponRewardsList(context);
                }
              },
            ),
          ),

          // Bottom Navigation Bar
          const BottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () {
          final isShopItem =
              controller.selectedBackpackItemType.value == 'Shop Item';
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tab selector
              _buildTabSelector(context, isShopItem),

              const SizedBox(height: 16),

              // Section header
              Text(
                isShopItem
                    ? context.l10n.backpackShopItems
                    : context.l10n.backpackGashaponRewards,
                style: context.theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 12),

              // Search bar
              TextField(
                onChanged: (value) =>
                    controller.searchQuery.value = value,
                style: context.theme.textTheme.bodyMedium,
                decoration: InputDecoration(
                  hintText: context.l10n.backpackSearchHint,
                  hintStyle: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                  prefixIcon: Icon(
                    LucideIcons.search,
                    color: Colors.grey[500],
                  ),
                  filled: true,
                  fillColor: const Color(0xFF1F292B),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 16),
                ),
              ),

              const SizedBox(height: 12),

              // Filter dropdowns - different for each tab
              if (isShopItem) _buildShopItemFilters(context),
              if (!isShopItem) _buildGashaponFilters(context),

              const SizedBox(height: 16),

              // How's this work button
              GestureDetector(
                onTap: showHowItWorksDialog,
                child: Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1D5DC),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 4,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        LucideIcons.circleQuestionMark,
                        color: Colors.black,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.l10n.backpackHowItWorks,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabSelector(BuildContext context, bool isShopItem) {
    return Row(
      children: [
        // Shop Item Tab
        Expanded(
          child: GestureDetector(
            onTap: () => controller.onItemTypeSelect('Shop Item'),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: isShopItem
                    ? const Color(0xFF00FF9D)
                    : context.theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.shoppingBag,
                    color: isShopItem
                        ? Colors.black
                        : context.theme.colorScheme.onSurface,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.backpackShopTab,
                    style: context.theme.textTheme.bodyMedium?.copyWith(
                      color: isShopItem
                          ? Colors.black
                          : context.theme.colorScheme.onSurface,
                      fontWeight:
                          isShopItem ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Gashapon Tab
        Expanded(
          child: GestureDetector(
            onTap: () => controller.onItemTypeSelect('Gashapon Reward'),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: !isShopItem
                    ? const Color(0xFF00FF9D)
                    : context.theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.gift,
                    color: !isShopItem
                        ? Colors.black
                        : context.theme.colorScheme.onSurface,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.backpackGashaponTab,
                    style: context.theme.textTheme.bodyMedium?.copyWith(
                      color: !isShopItem
                          ? Colors.black
                          : context.theme.colorScheme.onSurface,
                      fontWeight:
                          !isShopItem ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShopItemFilters(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildFilterDropdown(
            hint: context.l10n.backpackRedeemMethod,
            value: controller.selectedRedeemMethod.value,
            items: controller.availableRedeemMethods,
            onChanged: (value) =>
                controller.selectedRedeemMethod.value = value ?? '',
            context: context,
            isHasAllSelection: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildFilterDropdown(
            hint: context.l10n.backpackShippingStatus,
            value: controller.selectedShippingStatus.value,
            items: controller.availableShippingStatuses,
            onChanged: (value) =>
                controller.selectedShippingStatus.value = value ?? '',
            context: context,
            isHasAllSelection: true,
          ),
        ),
      ],
    );
  }

  Widget _buildGashaponFilters(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildFilterDropdown(
            hint: context.l10n.backpackRedeemMethod,
            value: controller.selectedRedeemMethod.value,
            items: controller.availableRedeemMethods,
            onChanged: (value) =>
                controller.selectedRedeemMethod.value = value ?? '',
            context: context,
            isHasAllSelection: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildFilterDropdown(
            hint: context.l10n.backpackShippingStatus,
            value: controller.selectedShippingStatus.value,
            items: controller.availableShippingStatuses,
            onChanged: (value) =>
                controller.selectedShippingStatus.value = value ?? '',
            context: context,
            isHasAllSelection: true,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterDropdown({
    required String hint,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required BuildContext context,
    required bool isHasAllSelection,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF1F292B),
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value.isEmpty ? null : value,
          hint: Text(
            hint,
            style: TextStyle(color: Colors.grey[500], fontSize: 14),
          ),
          style: context.theme.textTheme.bodyMedium,
          dropdownColor: context.theme.colorScheme.surface,
          isExpanded: true,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          items: [
            if (isHasAllSelection)
              DropdownMenuItem<String>(
                value: '',
                child: Text(
                  context.l10n.backpackFilterAll,
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
            ...items.map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
            ),
          ],
          onChanged: onChanged,
          icon: Icon(
            LucideIcons.chevronDown,
            color: context.theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildShopItemsList(BuildContext context) {
    return Obx(() {
      // Handle loading state
      if (controller.isLoading.value && controller.shopItems.isEmpty) {
        return Center(
          child: CircularProgressIndicator(
            color: context.theme.colorScheme.primary,
          ),
        );
      }

      // Handle error state
      if (controller.error.value.isNotEmpty && controller.shopItems.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.circleAlert,
                color: context.theme.colorScheme.onSurface,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.backpackErrorLoadingItems,
                style: context.theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => controller.refreshItems(),
                child: Text(
                  context.l10n.backpackRetry,
                  style: TextStyle(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        );
      }

      // Handle empty state
      if (controller.filteredShopItems.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.archive,
                color: context.theme.colorScheme.onSurface,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.backpackNoItemsFound,
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }

      // Build the list with controller-driven infinite scroll
      return RefreshIndicator(
        onRefresh: controller.refreshItems,
        child: ListView.builder(
          controller: controller.scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.filteredShopItems.length +
              (controller.hasMoreShopItems.value ? 1 : 0),
          itemBuilder: (context, index) {
            // Bottom loader placeholder
            if (index == controller.filteredShopItems.length) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CircularProgressIndicator(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              );
            }

            final item = controller.filteredShopItems[index];
            return _buildShopItemCard(context, item);
          },
        ),
      );
    });
  }

  Widget _buildGashaponRewardsList(BuildContext context) {
    return Obx(() {
      // Handle loading state
      if (controller.isLoading.value && controller.gashaponRewards.isEmpty) {
        return Center(
          child: CircularProgressIndicator(
            color: context.theme.colorScheme.primary,
          ),
        );
      }

      // Handle error state
      if (controller.error.value.isNotEmpty &&
          controller.gashaponRewards.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.circleAlert,
                color: context.theme.colorScheme.onSurface,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.backpackErrorLoadingRewards,
                style: context.theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => controller.refreshItems(),
                child: Text(
                  context.l10n.backpackRetry,
                  style: TextStyle(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        );
      }

      // Handle empty state
      if (controller.filteredGashaponRewards.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.archive,
                color: context.theme.colorScheme.onSurface,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.backpackNoRewardsFound,
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }

      // Build the list with controller-driven infinite scroll
      return RefreshIndicator(
        onRefresh: controller.refreshItems,
        child: ListView.builder(
          controller: controller.scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.filteredGashaponRewards.length +
              (controller.hasMoreGashaponRewards.value ? 1 : 0),
          itemBuilder: (context, index) {
            // Bottom loader placeholder
            if (index == controller.filteredGashaponRewards.length) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CircularProgressIndicator(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              );
            }

            final reward = controller.filteredGashaponRewards[index];
            return _buildGashaponRewardCard(context, reward);
          },
        ),
      );
    });
  }

  Widget _buildShopItemCard(BuildContext context, BackpackItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Image and details
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Item image
                _buildItemImage(context, item.imageUrl),
                const SizedBox(width: 12),
                // Item details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.itemName.getLocalizedName(),
                        style: context.theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 6),
                      // Status badge
                      _buildStatusBadge(
                        context,
                        isRedeemed: item.isRedeemed,
                        isShippable: item.isShippable,
                        isShippingRequested: item.isShippingRequested,
                        shippingStatus:
                            item.localizedShippingStatus(context.l10n),
                      ),
                      const SizedBox(height: 6),
                      // Additional info
                      _buildShopItemInfo(context, item),
                    ],
                  ),
                ),
              ],
            ),
            // Action button
            const SizedBox(height: 12),
            _buildShopItemActionButton(context, item),
          ],
        ),
      ),
    );
  }

  Widget _buildGashaponRewardCard(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Image and details
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Item image
                _buildItemImage(context, reward.imageUrl),
                const SizedBox(width: 12),
                // Item details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reward.itemName.getLocalizedName(),
                        style: context.theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 6),
                      // Status badge
                      _buildStatusBadge(
                        context,
                        isRedeemed: reward.isRedeemed,
                        isShippable: reward.isShippable,
                        isShippingRequested: reward.isShippingRequested,
                        shippingStatus:
                            reward.localizedShippingStatus(context.l10n),
                      ),
                      const SizedBox(height: 6),
                      // Additional info
                      _buildGashaponRewardInfo(context, reward),
                    ],
                  ),
                ),
              ],
            ),
            // Action button
            const SizedBox(height: 12),
            _buildGashaponActionButton(context, reward),
          ],
        ),
      ),
    );
  }

  Widget _buildItemImage(BuildContext context, String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: imageUrl.isNotEmpty
          ? Image.network(
              imageUrl,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 64,
                  height: 64,
                  color: Colors.white,
                  child: Icon(
                    LucideIcons.archive,
                    color: context.theme.colorScheme.surface,
                  ),
                );
              },
            )
          : Container(
              width: 64,
              height: 64,
              color: Colors.white,
              child: Icon(
                LucideIcons.archive,
                color: context.theme.colorScheme.surface,
              ),
            ),
    );
  }

  Widget _buildStatusBadge(
    BuildContext context, {
    required bool isRedeemed,
    required bool isShippable,
    required bool isShippingRequested,
    required String shippingStatus,
  }) {
    String statusText;
    Color backgroundColor;
    Color textColor;
    IconData icon;

    if (isRedeemed) {
      statusText = context.l10n.backpackStatusRedeemed;
      backgroundColor = Colors.green.withValues(alpha: 0.2);
      textColor = Colors.green;
      icon = LucideIcons.circleCheck;
    } else if (isShippable && isShippingRequested) {
      statusText = shippingStatus;
      backgroundColor =
          context.theme.colorScheme.secondary.withValues(alpha: 0.2);
      textColor = context.theme.colorScheme.secondary;
      icon = LucideIcons.truck;
    } else {
      statusText = context.l10n.backpackStatusReadyToRedeem;
      backgroundColor =
          context.theme.colorScheme.primary.withValues(alpha: 0.2);
      textColor = context.theme.colorScheme.primary;
      icon = LucideIcons.circleCheck;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            statusText,
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopItemInfo(BuildContext context, BackpackItemModel item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Delivery type
        Row(
          children: [
            Icon(
              item.isShippable ? LucideIcons.truck : LucideIcons.mapPin,
              size: 12,
              color: Colors.white70,
            ),
            const SizedBox(width: 4),
            Text(
              item.isShippable
                  ? context.l10n.backpackDeliveryShipping
                  : context.l10n.backpackDeliveryPickup,
              style: context.theme.textTheme.bodySmall?.copyWith(
                color: Colors.white70,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        // Purchase date
        Row(
          children: [
            const Icon(
              LucideIcons.calendarDays,
              size: 12,
              color: Colors.white70,
            ),
            const SizedBox(width: 4),
            Text(
              context.l10n.backpackPurchasedAt(
                  DateFormatter.formatLocalizedDate(item.purchaseDate)),
              style: context.theme.textTheme.bodySmall?.copyWith(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ),
        // Location (for redeemable items)
        if (item.isRedeemable && item.redeemLocation != null) ...[
          const SizedBox(height: 2),
          Row(
            children: [
              const Icon(LucideIcons.mapPin, size: 12, color: Colors.white70),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  context.l10n.backpackPickupLocation(
                      item.redeemLocation!.address ??
                          context.l10n.backpackNotAvailable),
                  style: context.theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildGashaponRewardInfo(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Delivery type
        Row(
          children: [
            Icon(
              reward.isShippable ? LucideIcons.truck : LucideIcons.mapPin,
              size: 12,
              color: Colors.white70,
            ),
            const SizedBox(width: 4),
            Text(
              reward.isShippable
                  ? context.l10n.backpackDeliveryShipping
                  : context.l10n.backpackDeliveryPickup,
              style: context.theme.textTheme.bodySmall?.copyWith(
                color: Colors.white70,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        // Purchase date
        Row(
          children: [
            const Icon(LucideIcons.calendarDays,
                size: 12, color: Colors.white70),
            const SizedBox(width: 4),
            Text(
              context.l10n.backpackPurchasedAt(
                  DateFormatter.formatLocalizedDate(reward.purchaseDate)),
              style: context.theme.textTheme.bodySmall?.copyWith(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ),
        // Location (for redeemable items)
        if (reward.isRedeemable && reward.redeemLocation != null) ...[
          const SizedBox(height: 2),
          Row(
            children: [
              const Icon(LucideIcons.mapPin, size: 12, color: Colors.white70),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  context.l10n.backpackPickupLocation(
                      reward.redeemLocationAddress ??
                          context.l10n.backpackNotAvailable),
                  style: context.theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildShopItemActionButton(
    BuildContext context,
    BackpackItemModel item,
  ) {
    // Already redeemed - no action needed
    if (item.isRedeemed) {
      return _buildRedeemedStatus(context, item.redeemedDate);
    }

    // Shippable item - show shipping flow
    if (item.isShippable && !item.isRedeemable) {
      // Already shipping requested - show status
      if (item.isShippingRequested) {
        return _buildShippingStatus(context, item);
      }
      // Need to enter address first
      if (!controller.isUserAddressFilled()) {
        return _buildEnterAddressButton(
          context,
          onPressed: () => _showEnterAddressDialog(context, shopItem: item),
        );
      }
      // Ready to request shipping
      return _buildRequestToShipButton(
        context,
        onPressed: () => _showRequestToShipShopItemDialog(context, item),
      );
    }

    // Redeemable item - show redeem flow
    if (item.isRedeemable) {
      // Check if code is already generated
      if (item.redeemCode != null && !_isShopItemCodeExpired(item)) {
        return _buildSelfRedeemCodeDisplay(context, item);
      }

      // Self redeem
      if (item.isRedeemByYourself) {
        return _buildRedeemButton(
          context,
          text: context.l10n.backpackSelfRedeem,
          onPressed: () => _showSelfRedeemConfirmationDialog(context, item),
        );
      }
      // Staff redeem
      return _buildRedeemButton(
        context,
        text: context.l10n.backpackShowQrCode,
        onPressed: () => _showStaffRedeemDialog(context, item),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildGashaponActionButton(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    // Already redeemed - no action needed
    if (reward.isRedeemed) {
      return _buildRedeemedStatus(context, reward.redeemedDate);
    }

    // Shippable item - show shipping flow
    if (reward.isShippable && !reward.isRedeemable) {
      // Already shipping requested - show status
      if (reward.isShippingRequested) {
        return _buildGashaponShippingStatus(context, reward);
      }
      // Need to enter address first
      if (!controller.isUserAddressFilled()) {
        return _buildEnterAddressButton(
          context,
          onPressed: () =>
              _showEnterAddressDialog(context, gashaponReward: reward),
        );
      }
      // Ready to request shipping
      return _buildRequestToShipButton(
        context,
        onPressed: () =>
            _showRequestToShipGashaponRewardDialog(context, reward),
      );
    }

    // Redeemable item - show redeem flow
    if (reward.isRedeemable) {
      // Check if code is already generated
      if (reward.redeemCode != null && !_isGashaponCodeExpired(reward)) {
        return _buildGashaponSelfRedeemCodeDisplay(context, reward);
      }

      // Self redeem
      if (reward.isRedeemByYourself) {
        return _buildRedeemButton(
          context,
          text: context.l10n.backpackSelfRedeem,
          onPressed: () =>
              _showGashaponSelfRedeemConfirmationDialog(context, reward),
        );
      }
      // Staff redeem
      return _buildRedeemButton(
        context,
        text: context.l10n.backpackShowQrCode,
        onPressed: () => _showGashaponStaffRedeemDialog(context, reward),
      );
    }

    return const SizedBox.shrink();
  }

  // ==================== Common UI Components ====================

  Widget _buildRedeemedStatus(BuildContext context, DateTime? redeemedDate) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        redeemedDate != null
            ? context.l10n.backpackRedeemedAt(
                DateFormatter.formatDateWithTime(redeemedDate))
            : context.l10n.backpackRedeemedLabel,
        style: const TextStyle(
          color: Colors.white54,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildShippingStatus(BuildContext context, BackpackItemModel item) {
    return Column(
      children: [
        if (item.trackingNumber != null)
          Text(
            context.l10n.backpackTrackingNo(item.trackingNumber!),
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: Colors.white70,
            ),
          ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: context.theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: item.shippingInfo?.status == ShippingInfoStatus.shipped
                  ? context.theme.colorScheme.secondary
                  : (item.shippingInfo?.status == ShippingInfoStatus.received
                      ? Colors.green
                      : Colors.white70),
            ),
          ),
          child: Text(
            item.localizedShippingStatus(context.l10n),
            style: TextStyle(
              color: item.shippingInfo?.status == ShippingInfoStatus.shipped
                  ? context.theme.colorScheme.secondary
                  : (item.shippingInfo?.status == ShippingInfoStatus.received
                      ? Colors.green
                      : Colors.white70),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildGashaponShippingStatus(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    return Column(
      children: [
        if (reward.trackingNumber != null)
          Text(
            context.l10n.backpackTrackingNo(reward.trackingNumber!),
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: Colors.white70,
            ),
          ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: context.theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: reward.shippingInfo?.status == ShippingInfoStatus.shipped
                  ? context.theme.colorScheme.secondary
                  : (reward.shippingInfo?.status == ShippingInfoStatus.received
                      ? Colors.green
                      : Colors.white70),
            ),
          ),
          child: Text(
            reward.localizedShippingStatus(context.l10n),
            style: TextStyle(
              color: reward.shippingInfo?.status == ShippingInfoStatus.shipped
                  ? context.theme.colorScheme.secondary
                  : (reward.shippingInfo?.status == ShippingInfoStatus.received
                      ? Colors.green
                      : Colors.white70),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildEnterAddressButton(
    BuildContext context, {
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.theme.colorScheme.primary,
          foregroundColor: context.theme.colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          context.l10n.backpackEnterAddress,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildRequestToShipButton(
    BuildContext context, {
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.theme.colorScheme.primary,
          foregroundColor: context.theme.colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          context.l10n.backpackRequestToShip,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildRedeemButton(
    BuildContext context, {
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.theme.colorScheme.primary,
          foregroundColor: context.theme.colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildSelfRedeemCodeDisplay(
    BuildContext context,
    BackpackItemModel item,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.theme.colorScheme.primary),
      ),
      child: Column(
        children: [
          Text(
            context.l10n.backpackRedeemCode,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            item.redeemCode!,
            style: TextStyle(
              color: context.theme.colorScheme.primary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (item.redeemCodeExpiredDate != null) ...[
            const SizedBox(height: 8),
            ExpireCountdown(expiredAt: item.redeemCodeExpiredDate!),
          ],
        ],
      ),
    );
  }

  Widget _buildGashaponSelfRedeemCodeDisplay(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.theme.colorScheme.primary),
      ),
      child: Column(
        children: [
          Text(
            context.l10n.backpackRedeemCode,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            reward.redeemCode!,
            style: TextStyle(
              color: context.theme.colorScheme.primary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (reward.redeemCodeExpiredDate != null) ...[
            const SizedBox(height: 8),
            ExpireCountdown(expiredAt: reward.redeemCodeExpiredDate!),
          ],
        ],
      ),
    );
  }

  // ==================== Dialog Methods ====================

  void _showEnterAddressDialog(
    BuildContext context, {
    BackpackItemModel? shopItem,
    BackpackGashaponRewardModel? gashaponReward,
  }) {
    Get.dialog(
      _GenericDialog(
        title: context.l10n.backpackEnterAddressTitle,
        content: Text(
          context.l10n.backpackEnterAddressContent,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
        actions: [
          _DialogButton(
            text: context.l10n.backpackEnterAddressButton,
            onPressed: () async {
              final result = await Get.toNamed(AppRoutes.EDIT_ADDRESS);
              if (result != null && result == true) {
                controller.refreshItems();
              }
            },
            filled: true,
          ),
          const SizedBox(height: 8),
          _DialogButton(
            text: context.l10n.backpackCancel,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  void _showRequestToShipShopItemDialog(
    BuildContext context,
    BackpackItemModel item,
  ) {
    Get.dialog(
      _GenericDialog(
        title: context.l10n.backpackConfirmShipping,
        content: Column(
          children: [
            Text(
              item.itemName.getLocalizedName(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.backpackConfirmShippingContent,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          _DialogButton(
            text: context.l10n.backpackConfirm,
            onPressed: () async {
              final successMessage = context.l10n.backpackShippingSuccess;
              final result =
                  await controller.requestToShipBackpackShopItem(item.id);
              if (result is Ok<BackpackItemModel>) {
                _showSuccessDialog(context, message: successMessage);
              }
            },
            filled: true,
          ),
          const SizedBox(height: 8),
          _DialogButton(
            text: context.l10n.backpackCancel,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  void _showRequestToShipGashaponRewardDialog(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    Get.dialog(
      _GenericDialog(
        title: context.l10n.backpackConfirmShipping,
        content: Column(
          children: [
            Text(
              reward.itemName.getLocalizedName(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.backpackConfirmShippingContent,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          _DialogButton(
            text: context.l10n.backpackConfirm,
            onPressed: () async {
              final successMessage = context.l10n.backpackShippingSuccess;
              final result = await controller
                  .requestToShipBackpackGashaponReward(reward.id);
              if (result is Ok<BackpackGashaponRewardModel>) {
                _showSuccessDialog(context, message: successMessage);
              }
            },
            filled: true,
          ),
          const SizedBox(height: 8),
          _DialogButton(
            text: context.l10n.backpackCancel,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  void _showSelfRedeemConfirmationDialog(
      BuildContext context, BackpackItemModel item) {
    Get.dialog(
      _GenericDialog(
        title: context.l10n.backpackConfirmRedeem,
        content: Column(
          children: [
            Text(
              item.itemName.getLocalizedName(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              context.l10n.backpackRedeemConditionWarning,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          _DialogButton(
            text: context.l10n.backpackConfirm,
            onPressed: () async {
              await controller.requestToRedeemBackpackShopItem(item.id);
              await controller.refreshItems();
            },
            filled: true,
          ),
          const SizedBox(height: 8),
          _DialogButton(
            text: context.l10n.backpackCancel,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  void _showGashaponSelfRedeemConfirmationDialog(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    Get.dialog(
      _GenericDialog(
        title: context.l10n.backpackConfirmRedeem,
        content: Column(
          children: [
            Text(
              reward.itemName.getLocalizedName(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              context.l10n.backpackRedeemConditionWarning,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          _DialogButton(
            text: context.l10n.backpackConfirm,
            onPressed: () async {
              await controller.requestToRedeemBackpackGashaponReward(reward.id);
              await controller.refreshItems();
            },
            filled: true,
          ),
          const SizedBox(height: 8),
          _DialogButton(
            text: context.l10n.backpackCancel,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  void _showStaffRedeemDialog(BuildContext context, BackpackItemModel item) {
    controller.requestToScanBackpackShopItem(item.id);
    Get.dialog(
      _StaffRedeemShopItemDialog(
        item: item,
        onClose: () {
          controller.refreshItems();
        },
      ),
    );
  }

  void _showGashaponStaffRedeemDialog(
    BuildContext context,
    BackpackGashaponRewardModel reward,
  ) {
    controller.requestToScanBackpackGashaponReward(reward.id);
    Get.dialog(
      _StaffRedeemGashaponDialog(
        reward: reward,
        onClose: () {
          controller.refreshItems();
        },
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, {required String message}) {
    Get.dialog(
      _GenericDialog(
        title: message,
        content: Center(
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF01DF71), width: 3),
            ),
            child: const Center(
              child:
                  Icon(LucideIcons.check, color: Color(0xFF01DF71), size: 56),
            ),
          ),
        ),
        actions: [
          _DialogButton(
            text: context.l10n.backpackBackToList,
            onPressed: () {
              controller.refreshItems();
            },
          ),
        ],
      ),
    );
  }

  // ==================== Helper Methods ====================

  bool _isShopItemCodeExpired(BackpackItemModel item) {
    final redeemCodeExpiredDate = item.redeemCodeExpiredDate;
    if (redeemCodeExpiredDate == null) return false;
    return redeemCodeExpiredDate.isBefore(DateTime.now());
  }

  bool _isGashaponCodeExpired(BackpackGashaponRewardModel reward) {
    final redeemCodeExpiredDate = reward.redeemCodeExpiredDate;
    if (redeemCodeExpiredDate == null) return false;
    return redeemCodeExpiredDate.isBefore(DateTime.now());
  }
}

// ==================== Dialog Widgets ====================

class _GenericDialog extends StatelessWidget {
  const _GenericDialog({
    required this.title,
    required this.actions,
    this.content,
  });

  final String title;
  final Widget? content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            if (content != null) ...[const SizedBox(height: 32), content!],
            const SizedBox(height: 32),
            ...actions,
          ],
        ),
      ),
    );
  }
}

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.text,
    required this.onPressed,
    this.filled = false,
  });

  final String text;
  final VoidCallback onPressed;
  final bool filled;

  void _handlePress(BuildContext context) {
    Navigator.of(context).pop();
    onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: filled
          ? ElevatedButton(
              onPressed: () => _handlePress(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.theme.colorScheme.primary,
                foregroundColor: context.theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            )
          : OutlinedButton(
              onPressed: () => _handlePress(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
    );
  }
}

class _StaffRedeemShopItemDialog extends GetView<BackpackController> {
  const _StaffRedeemShopItemDialog({
    required this.item,
    required this.onClose,
  });

  final BackpackItemModel item;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final redeemLocationAddress =
        item.redeemLocation?.address ?? context.l10n.backpackUnknownLocation;
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.itemName.getLocalizedName(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _buildQrCode(context),
            const SizedBox(height: 32),
            Text(
              context.l10n.backpackShowQrCodeInstruction,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: context.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(LucideIcons.mapPin, color: Colors.white, size: 16),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      redeemLocationAddress,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _DialogButton(
              text: context.l10n.backpackClose,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrCode(BuildContext context) {
    return Obx(
      () {
        if (controller.isRequestingToScan.value) {
          return const SizedBox(
            width: 150,
            height: 150,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (controller.requestToScanError.value.isNotEmpty) {
          return SizedBox(
            width: 150,
            height: 150,
            child: Center(
              child: Text(
                controller.requestToScanError.value,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (controller.requestToScanResponse.value == null) {
          return SizedBox(
            width: 150,
            height: 150,
            child: Center(
              child: Text(
                context.l10n.backpackFailedToGenerateQr,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return Container(
          width: 150,
          height: 150,
          color: Colors.grey[300],
          child: Center(
            child: QrImageView(
              data: jsonEncode(
                controller.requestToScanResponse.value!.apiModel.toJson(),
              ),
              size: 133,
            ),
          ),
        );
      },
    );
  }
}

class _StaffRedeemGashaponDialog extends GetView<BackpackController> {
  const _StaffRedeemGashaponDialog({
    required this.reward,
    required this.onClose,
  });

  final BackpackGashaponRewardModel reward;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final redeemLocationAddress =
        reward.redeemLocationAddress ?? context.l10n.backpackUnknownLocation;
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              reward.itemName.getLocalizedName(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _buildQrCode(context),
            const SizedBox(height: 32),
            Text(
              context.l10n.backpackShowQrCodeInstruction,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: context.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(LucideIcons.mapPin, color: Colors.white, size: 16),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      redeemLocationAddress,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _DialogButton(
              text: context.l10n.backpackClose,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrCode(BuildContext context) {
    return Obx(
      () {
        if (controller.isRequestingToScan.value) {
          return const SizedBox(
            width: 150,
            height: 150,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (controller.requestToScanError.value.isNotEmpty) {
          return SizedBox(
            width: 150,
            height: 150,
            child: Center(
              child: Text(
                controller.requestToScanError.value,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (controller.requestToScanResponse.value == null) {
          return SizedBox(
            width: 150,
            height: 150,
            child: Center(
              child: Text(
                context.l10n.backpackFailedToGenerateQr,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return Container(
          width: 150,
          height: 150,
          color: Colors.grey[300],
          child: Center(
            child: QrImageView(
              data: jsonEncode(
                controller.requestToScanResponse.value!.apiModel.toJson(),
              ),
              size: 133,
            ),
          ),
        );
      },
    );
  }
}
