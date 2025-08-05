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
          _buildSearchAndFilters(),

          // Items List
          Expanded(
            child: _buildItemsList(),
          ),

          // Bottom Navigation Bar
          const BottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Search bar
          Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFF7F9FB)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),
                const Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    onChanged: (value) => controller.searchQuery.value = value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Roboto Condensed',
                    ),
                    decoration: const InputDecoration(
                      hintText: "What's you looking for?",
                      hintStyle: TextStyle(
                        color: Color(0xFFF7F9FB),
                        fontSize: 14,
                        fontFamily: 'Roboto Condensed',
                      ),
                      border: InputBorder.none,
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.help_outline,
                      color: Color(0xFF010516),
                      size: 12,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "How's this work?",
                    style: TextStyle(
                      color: Color(0xFF010516),
                      fontSize: 12,
                      fontFamily: 'Roboto Condensed',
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
  }) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFF7F9FB)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value.isEmpty ? null : value,
          hint: Text(
            hint,
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 14,
              fontFamily: 'Roboto Condensed',
            ),
          ),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontFamily: 'Roboto Condensed',
          ),
          dropdownColor: const Color(0xFF1F292B),
          items: [
            const DropdownMenuItem<String>(
              value: '',
              child: Text('All'),
            ),
            ...items.map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              ),
            ),
          ],
          onChanged: onChanged,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildItemsList() {
    return Obx(() {
      // Handle loading state
      if (controller.isLoading.value && controller.items.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF01DF71),
          ),
        );
      }

      // Handle error state
      if (controller.error.value.isNotEmpty && controller.items.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.white,
                size: 48,
              ),
              const SizedBox(height: 16),
              const Text(
                'Error loading items',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => controller.refreshItems(),
                child: const Text(
                  'Retry',
                  style: TextStyle(
                    color: Color(0xFF01DF71),
                  ),
                ),
              ),
            ],
          ),
        );
      }

      // Handle empty state
      if (controller.filteredItems.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.inventory_2_outlined,
                color: Colors.white,
                size: 48,
              ),
              SizedBox(height: 16),
              Text(
                'No items found',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        );
      }

      // Build the list
      return RefreshIndicator(
        onRefresh: controller.refreshItems,
        color: const Color(0xFF01DF71),
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.filteredItems.length +
              (controller.hasMoreItems.value ? 1 : 0),
          itemBuilder: (context, index) {
            // Load more indicator
            if (index == controller.filteredItems.length) {
              return Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(
                        color: Color(0xFF01DF71),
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
                          backgroundColor: const Color(0xFF01DF71),
                          foregroundColor: const Color(0xFF010516),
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
            return _buildItemCard(item);
          },
        ),
      );
    });
  }

  Widget _buildItemCard(BackpackItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1F292B),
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
                  color: const Color(0xFFF7F9FB),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: Color(0xFF1F292B),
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
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Roboto Condensed',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.redeemMethod,
                      style: const TextStyle(
                        color: Color(0xFF01DF71),
                        fontSize: 12,
                        fontFamily: 'Roboto Condensed',
                      ),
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
