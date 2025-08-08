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
          Row(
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
      if (controller.isLoading.value && controller.items.isEmpty) {
        return Center(
          child: CircularProgressIndicator(
            color: context.theme.colorScheme.primary,
          ),
        );
      }

      // Handle error state
      if (controller.error.value.isNotEmpty && controller.items.isEmpty) {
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
      if (controller.filteredItems.isEmpty) {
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

      // Build the list
      return RefreshIndicator(
        onRefresh: controller.refreshItems,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.filteredItems.length +
              (controller.hasMoreItems.value ? 1 : 0),
          itemBuilder: (context, index) {
            // Load more indicator
            if (index == controller.filteredItems.length) {
              return Obx(() {
                if (controller.isLoading.value) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: CircularProgressIndicator(
                        color: context.theme.colorScheme.primary,
                      ),
                    ),
                  );
                }

                // Show load more button instead of automatic loading
                if (controller.hasMoreItems.value) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: ElevatedButton(
                        onPressed: () => controller.loadMoreItems(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.theme.colorScheme.primary,
                          foregroundColor: context.theme.colorScheme.onPrimary,
                        ),
                        child: const Text('Load More'),
                      ),
                    ),
                  );
                }

                return const SizedBox.shrink();
              });
            }

            final item = controller.filteredItems[index];
            return _buildItemCard(context, item);
          },
        ),
      );
    });
  }

  Widget _buildItemCard(BuildContext context, BackpackItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        onTap: () => Get.toNamed(
          AppRoutes.BACKPACK_ITEM_DETAIL,
          arguments: item,
        ),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Item image placeholder
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.inventory_2_outlined,
                  color: context.theme.colorScheme.surface,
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
