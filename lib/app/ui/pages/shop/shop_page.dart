import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/shop_controller.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/banner_carousel.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/searchable_dropdown_form_field.dart';
import 'package:walkwing/app/ui/widgets/shop_filter_bar.dart';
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
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        SizedBox(height: 8),
                        _ShopSearchField(),
                        SizedBox(height: 12),
                        _ShopLocationSelector(),
                        SizedBox(height: 12),
                        _ShopCategorySelector(),
                        SizedBox(height: 16),
                        _PromoBanner(),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                  _ShopGrid(),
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

class _ShopSearchField extends GetView<ShopController> {
  const _ShopSearchField();

  @override
  Widget build(BuildContext context) {
    return ShopSearchField(
      hintText: context.l10n.searchByShopName,
      onChanged: (value) => controller.searchQuery = value,
    );
  }
}

class _PromoBanner extends GetView<ShopController> {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.bannersLoading.value) {
        return const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      }

      if (controller.banners.isEmpty) {
        return const SizedBox.shrink();
      }

      return BannerCarousel(
        banners: controller.banners,
        height: 120,
        borderRadius: 16,
      );
    });
  }
}

class _ShopLocationSelector extends GetView<ShopController> {
  const _ShopLocationSelector();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Obx(() {
      return SearchableDropdownFormField<String>(
        value: controller.selectedProvince.isEmpty
            ? null
            : controller.selectedProvince,
        hintText: l10n.backpackFilterAll,
        searchHintText: l10n.backpackFilterAll,
        items: controller.availableProvinces,
        itemLabelBuilder: (p) => p,
        onChanged: (value) => controller.selectedProvince = value ?? '',
        prefixIcon: Icon(
          LucideIcons.mapPin,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: theme.colorScheme.surfaceContainer,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: theme.colorScheme.primary),
          ),
        ),
      );
    });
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
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => controller.selectedCategoryIndex = index,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? context.theme.colorScheme.primary
                          : context.theme.colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        controller.categoryDisplayNames[index],
                        style: TextStyle(
                          color: isSelected
                              ? context.theme.colorScheme.onPrimary
                              : context.theme.colorScheme.onSurface,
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
        return const SliverFillRemaining(
          child: Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.error != null) {
        return SliverFillRemaining(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${context.l10n.error}: ${controller.error}',
                  style: TextStyle(color: context.theme.colorScheme.error),
                ),
                ElevatedButton(
                  onPressed: () => controller.loadShops(),
                  child: Text(context.l10n.retry),
                ),
              ],
            ),
          ),
        );
      }

      if (controller.filteredShops.isEmpty) {
        return SliverFillRemaining(
          child: Center(
            child: Text(
              context.l10n.noFilteredShopsAvailable,
              style: TextStyle(color: context.theme.colorScheme.onSurface),
            ),
          ),
        );
      }

      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.68,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final shop = controller.filteredShops[index];
            return _ShopCard(shop: shop);
          },
          childCount: controller.filteredShops.length,
        ),
      );
    });
  }
}

class _ShopCard extends StatelessWidget {
  const _ShopCard({required this.shop});
  final ShopModel shop;

  String get _categoryName {
    final categories = shop.categoryNames;
    if (categories.isEmpty) return '';
    return categories.first;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.find<ShopController>().navigateToShopItems(shop);
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.network(
                      shop.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: context.theme.colorScheme.surfaceContainer,
                          child: Icon(
                            LucideIcons.store,
                            color: context.theme.colorScheme.onSurface,
                            size: 40,
                          ),
                        );
                      },
                    ),
                  ),
                  if (_categoryName.isNotEmpty)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: context.theme.colorScheme.surface
                              .withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _categoryName,
                          style: TextStyle(
                            color: context.theme.colorScheme.onSurface,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shop.name,
                      style: TextStyle(
                        color: context.theme.colorScheme.onSurface,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      shop.description,
                      style: TextStyle(
                        color: context.theme.colorScheme.onSurfaceVariant,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
