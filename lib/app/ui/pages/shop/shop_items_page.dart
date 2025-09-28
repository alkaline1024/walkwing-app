/// ShopItemsPage displays the shop items UI as designed in Figma
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/shop_items_controller.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/l10n/l10n.dart';

export 'shop_items_page.dart';

class ShopItemsPage extends GetView<ShopItemsController> {
  const ShopItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.shop,
      child: const Column(
        spacing: 10,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ShopSearchBar(),
                _BalanceDisplay(),
                _ShopNameDisplay(),
                _ItemCatalogsButton(),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: _ShopItemsGrid(),
            ),
          ),
          BottomNavBar(currentIndex: 4),
        ],
      ),
    );
  }
}

class _ShopSearchBar extends GetView<ShopItemsController> {
  const _ShopSearchBar();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: TextField(
        onChanged: (value) => controller.selectedCategoryIndex = value,
        decoration: InputDecoration(
          hintText: l10n.whatAreYouLookingFor,
          hintStyle: const TextStyle(color: Color(0xFFF7F9FB), fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Colors.white),
          filled: true,
          fillColor: const Color(0xFF1F292B),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFF7F9FB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFF7F9FB)),
          ),
        ),
      ),
    );
  }
}

class _BalanceDisplay extends GetView<ShopItemsController> {
  const _BalanceDisplay();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.account_balance_wallet,
          color: Colors.white,
          size: 24,
        ),
        const SizedBox(width: 8),
        Obx(
          () => Text(
            'Balance ${controller.userBalance.value} ${l10n.wwPoints}',
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _ShopNameDisplay extends GetView<ShopItemsController> {
  const _ShopNameDisplay();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        controller.shopName,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ItemCatalogsButton extends StatelessWidget {
  const _ItemCatalogsButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: () {
          // TODO(cotton): Implement item catalogs functionality
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF01DF71),
          foregroundColor: const Color(0xFF010516),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 4,
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Item Catalogs',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _ShopItemsGrid extends GetView<ShopItemsController> {
  const _ShopItemsGrid();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.error.value.isNotEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Error: ${controller.error.value}',
                style: const TextStyle(color: Colors.red),
              ),
              ElevatedButton(
                onPressed: () => controller.loadShopItems(),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      if (controller.filteredItems.isEmpty) {
        return const Center(
          child: Text(
            'No items available',
            style: TextStyle(color: Colors.white),
          ),
        );
      }

      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.75, // Adjust aspect ratio to prevent overflow
        ),
        itemCount: controller.filteredItems.length,
        itemBuilder: (context, index) {
          final item = controller.filteredItems[index];
          return _ShopItemCard(item: item);
        },
      );
    });
  }
}

class _ShopItemCard extends StatelessWidget {
  const _ShopItemCard({required this.item});
  final ShopItemModel item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.find<ShopItemsController>().navigateToItemDetail(item);
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: context.theme.colorScheme.surface,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
              child: _buildImageWidget(),
            ),
            const SizedBox(height: 8), // Reduced from 10
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ), // Reduced padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name.getLocalizedName(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4), // Reduced from 8
                  Text(
                    '${item.price} \$WW Points',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    '${item.carbonPrice} \$CC Points',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget() {
    return Image.network(
      item.imageUrl,
      width: double.infinity,
      height: 120, // Reduced from 188 to prevent overflow
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: double.infinity,
          height: 160,
          color: Colors.grey[800],
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: 160, // Reduced from 188 to prevent overflow
          color: Colors.grey[800],
          child: const Icon(
            Icons.inventory,
            color: Colors.white,
            size: 30, // Reduced icon size
          ),
        );
      },
    );
  }
}
