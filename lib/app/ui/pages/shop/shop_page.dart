/// ShopPage displays the shop UI as designed in Figma, including navigation bar, search, categories, and shop cards.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/pages/shop/shop_controller.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';

export 'shop_page.dart';

class ShopPage extends GetView<ShopController> {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      title: 'Shop',
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          spacing: 10,
          children: [
            _ShopSearchBar(),
            _ShopCategorySelector(),
            Expanded(child: _ShopGrid()),
            BottomNavBar(currentIndex: 4),
          ],
        ),
      ),
    );
  }
}

class _ShopSearchBar extends GetView<ShopController> {
  const _ShopSearchBar();

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: controller.updateSearch,
      decoration: InputDecoration(
        hintText: 'What’s you looking for?',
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
    );
  }
}

class _ShopCategorySelector extends GetView<ShopController> {
  const _ShopCategorySelector();

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 50),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 4),
        clipBehavior: Clip.none,
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return Obx(() {
            final isSelected = controller.selectedCategoryIndex.value == index;
            return InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => controller.selectCategory(index),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF01DF71) // Figma green
                      : Theme.of(context)
                          .colorScheme
                          .surface, // dark background
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: Text(
                    controller.categories[index].name,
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
          });
        },
      ),
    );
  }
}

class _ShopGrid extends GetView<ShopController> {
  const _ShopGrid();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 165 / 220,
        ),
        itemCount: controller.shops.length,
        itemBuilder: (context, index) {
          final shop = controller.shops[index];
          return _ShopCard(shop: shop);
        },
      ),
    );
  }
}

class _ShopCard extends GetView<ShopController> {
  const _ShopCard({required this.shop});
  final ShopCardData shop;

  @override
  Widget build(BuildContext context) {
    final isAsset = shop.imageUrl.startsWith('assets/');
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F292B),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              topRight: Radius.circular(14),
            ),
            child: isAsset
                ? Image.asset(
                    shop.imageUrl,
                    width: double.infinity,
                    height: 120,
                    fit: BoxFit.cover,
                  )
                : Image.network(
                    shop.imageUrl,
                    width: double.infinity,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              shop.name,
              style: const TextStyle(
                color: Color(0xFFF7F9FB),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
