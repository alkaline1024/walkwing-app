import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/how_it_works_dialog.dart';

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
    return MainLayout(
      title: 'Backpack',
      child: Column(
        children: [
          // Search and Filters
          _buildSearchAndFilters(context),

          // Items List
          Expanded(
            child: _buildItemsList(context),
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
      child: Column(
        children: [
          // Search bar
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),
                const Icon(
                  Icons.search,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    onChanged: (value) => controller.searchQuery.value = value,
                    style: context.theme.textTheme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: "What's you looking for?",
                      hintStyle: context.theme.textTheme.bodyMedium,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Filter dropdowns
          Obx(
            () {
              return Row(
                children: [
                  Expanded(
                    child: _buildFilterDropdown(
                      hint: 'Redeem Method',
                      value: controller.selectedRedeemMethod.value,
                      items: controller.availableRedeemMethods,
                      onChanged: (value) =>
                          controller.selectedRedeemMethod.value = value ?? '',
                      context: context,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _buildFilterDropdown(
                      hint: 'Shipping Status',
                      value: controller.selectedShippingStatus.value,
                      items: controller.availableShippingStatuses,
                      onChanged: (value) =>
                          controller.selectedShippingStatus.value = value ?? '',
                      context: context,
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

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
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.help_outline,
                    color: Colors.black,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "How's this work?",
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String hint,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required BuildContext context,
  }) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value.isEmpty ? null : value,
          hint: Text(
            hint,
            style: context.theme.textTheme.bodyMedium,
          ),
          style: context.theme.textTheme.bodyMedium,
          dropdownColor: context.theme.colorScheme.surface,
          isExpanded: true,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          items: [
            DropdownMenuItem<String>(
              value: '',
              child: Text(
                'All',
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
            Icons.keyboard_arrow_down,
            color: context.theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildItemsList(BuildContext context) {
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
                Icons.error_outline,
                color: context.theme.colorScheme.onSurface,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading items',
                style: context.theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => controller.refreshItems(),
                child: Text(
                  'Retry',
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
                Icons.inventory_2_outlined,
                color: context.theme.colorScheme.onSurface,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                'No items found',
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
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: controller.filteredShopItems.length +
              (controller.hasMoreItems.value ? 1 : 0),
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
            return _buildItemCard(context, item);
          },
        ),
      );
    });
  }

  Widget _buildItemCard(BuildContext context, BackpackShopItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        onTap: () => Get.toNamed(
          AppRoutes.BACKPACK_SHOP_ITEM_DETAIL,
          arguments: item,
        ),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Item image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: item.imageUrl.isNotEmpty
                    ? Image.network(
                        item.imageUrl,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 48,
                            height: 48,
                            color: Colors.white,
                            child: Icon(
                              Icons.inventory_2_outlined,
                              color: context.theme.colorScheme.surface,
                            ),
                          );
                        },
                      )
                    : Container(
                        width: 48,
                        height: 48,
                        color: Colors.white,
                        child: Icon(
                          Icons.inventory_2_outlined,
                          color: context.theme.colorScheme.surface,
                        ),
                      ),
              ),

              const SizedBox(width: 16),

              // Item details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemName,
                      style: context.theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.redeemMethod,
                      style: context.theme.textTheme.bodySmall
                          ?.copyWith(color: context.theme.colorScheme.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
