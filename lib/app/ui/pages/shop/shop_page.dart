import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/shop_controller.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/l10n.dart';

export 'shop_page.dart';

class ShopPage extends GetView<ShopController> {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.shop,
      child: const Column(
        children: [
          Expanded(
            child: SafeArea(
              minimum: EdgeInsets.symmetric(horizontal: 16),
              bottom: false,
              child: Column(
                spacing: 10,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 8),
                      _ShopSearchBar(),
                      _ShopCategorySelector(),
                    ],
                  ),
                  Expanded(
                    child: _ShopGrid(),
                  ),
                ],
              ),
            ),
          ),
          BottomNavBar(currentIndex: 4),
        ],
      ),
    );
  }
}

class _ShopSearchBar extends GetView<ShopController> {
  const _ShopSearchBar();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextField(
      onChanged: (value) => controller.searchQuery = value,
      decoration: InputDecoration(
        hintText: l10n.whatAreYouLookingFor,
        hintStyle: const TextStyle(color: Color(0xFFF7F9FB), fontSize: 14),
        prefixIcon: const Icon(LucideIcons.search, color: Colors.white),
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
    );
  }
}

class _ShopCategorySelector extends GetView<ShopController> {
  const _ShopCategorySelector();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.categories.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        constraints: const BoxConstraints(maxHeight: 50),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(vertical: 8),
          clipBehavior: Clip.none,
          itemCount: controller.categoryDisplayNames.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            return Obx(
              () {
                final isSelected = controller.selectedCategoryIndex == index;
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => controller.selectedCategoryIndex = index,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? context.theme.colorScheme.primary
                          : Theme.of(context)
                              .colorScheme
                              .surface, // dark background
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(
                      child: Text(
                        controller.categoryDisplayNames[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.visible,
                        softWrap: true,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
    });
  }
}

class _ShopGrid extends GetView<ShopController> {
  const _ShopGrid();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.error != null) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${context.l10n.error}: ${controller.error}',
                style: const TextStyle(color: Colors.red),
              ),
              ElevatedButton(
                onPressed: () => controller.loadShops(),
                child: Text(context.l10n.retry),
              ),
            ],
          ),
        );
      }

      if (controller.filteredShops.isEmpty) {
        return Center(
          child: Text(
            context.l10n.noFilteredShopsAvailable,
            style: const TextStyle(color: Colors.white),
          ),
        );
      }

      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          childAspectRatio: 0.75, // Increase card height relative to width
        ),
        itemCount: controller.filteredShops.length,
        itemBuilder: (context, index) {
          final shop = controller.filteredShops[index];
          return _ShopCard(shop: shop);
        },
      );
    });
  }
}

class _ShopCard extends StatelessWidget {
  const _ShopCard({required this.shop});
  final ShopModel shop;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.find<ShopController>().navigateToShopItems(shop);
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1F292B),
          borderRadius:
              BorderRadius.circular(16), // Slightly larger border radius
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: FutureBuilder<Widget>(
                future: _loadShopImage(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Container(
                      width: double.infinity,
                      height: 160, // Increased from 120 to 160
                      color: Colors.grey[800],
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      ),
                    );
                  }

                  if (snapshot.hasData) {
                    return snapshot.data!;
                  }

                  // Fallback when image fails to load
                  return Container(
                    width: double.infinity,
                    height: 160, // Increased from 120 to 160
                    color: Colors.grey[800],
                    child: const Icon(
                      LucideIcons.store,
                      color: Colors.white,
                      size: 50, // Slightly larger icon
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12), // Increased spacing
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                shop.name,
                style: const TextStyle(
                  color: Color(0xFFF7F9FB),
                  fontSize: 15, // Slightly larger font
                  fontWeight: FontWeight.w500, // Slightly bolder
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 8), // Add bottom padding
          ],
        ),
      ),
    );
  }

  Future<Widget> _loadShopImage() async {
    return Image.network(
      shop.imageUrl,
      width: double.infinity,
      height: 160, // Increased from 120 to 160
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: 160, // Increased from 120 to 160
          color: Colors.grey[800],
          child: const Icon(
            LucideIcons.store,
            color: Colors.white,
            size: 50, // Slightly larger icon
          ),
        );
      },
    );
  }
}
