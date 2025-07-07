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
      child: Column(
        spacing: 10,
        children: [
          _ShopSearchBar(),
          _ShopCategorySelector(),
          Expanded(child: _ShopGrid()),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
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
      ),
    );
  }
}

class _ShopCategorySelector extends GetView<ShopController> {
  const _ShopCategorySelector();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          return Obx(() {
            final isSelected = controller.selectedCategoryIndex.value == index;
            return ChoiceChip(
              label: Text(
                category.name,
                style: const TextStyle(color: Color(0xFFF7F9FB), fontSize: 12),
              ),
              avatar: Icon(category.icon, color: Colors.white, size: 20),
              backgroundColor: isSelected
                  ? const Color(0xFF01DF71)
                  : const Color(0xFF1F292B),
              selected: isSelected,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              onSelected: (_) => controller.selectCategory(index),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(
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

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isActive,
  });
  final IconData icon;
  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? const Color(0xFF01DF71) : Colors.white),
        Text(
          label,
          style: TextStyle(
            color: isActive ? const Color(0xFF01DF71) : Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
