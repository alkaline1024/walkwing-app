import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShopController extends GetxController {
  final RxList<ShopCategory> categories = <ShopCategory>[
    const ShopCategory('Food', Icons.restaurant),
    const ShopCategory('Drink', Icons.local_drink),
    const ShopCategory('Shopping', Icons.shopping_cart),
    const ShopCategory('Entertain', Icons.movie),
    const ShopCategory('Travel', Icons.flight),
  ].obs;

  final RxInt selectedCategoryIndex = 0.obs;
  final RxString searchQuery = ''.obs;

  final RxList<ShopCardData> shops = <ShopCardData>[
    const ShopCardData('Shop Name', 'assets/images/walkwing_logo.png'),
    const ShopCardData('Shop Name', 'assets/images/walkwing_logo.png'),
    const ShopCardData('Shop Name', 'assets/images/walkwing_logo.png'),
    const ShopCardData('Shop Name', 'assets/images/walkwing_logo.png'),
  ].obs;

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }
}

class ShopCategory {
  const ShopCategory(this.name, this.icon);
  final String name;
  final IconData icon;
}

class ShopCardData {
  const ShopCardData(this.name, this.imageUrl);
  final String name;
  final String imageUrl;
}
