import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ShopController extends GetxController {
  ShopController({
    required ShopRepository shopRepository,
  }) : _shopRepository = shopRepository;

  final ShopRepository _shopRepository;

  // Reactive state
  final state = ShopState.initial().obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    state.value = state.value.copyWith(isLoading: true);

    // Load categories
    final categories = _shopRepository.getCategories();
    state.value = state.value.copyWith(categories: categories);

    // Load shops
    await loadShops();
  }

  Future<void> loadShops() async {
    try {
      final result = await _shopRepository.getShops();

      switch (result) {
        case Ok():
          state.value = state.value.copyWith(
            shops: result.value,
            isLoading: false,
            error: null,
          );
        case Error():
          state.value = state.value.copyWith(
            isLoading: false,
            error: result.error.toString(),
          );
          logger.e('Failed to load shops: ${result.error}');
      }
    } catch (e) {
      state.value = state.value.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      logger.e('Error loading shops', error: e);
    }
  }

  void selectCategory(int index) {
    state.value = state.value.copyWith(selectedCategoryIndex: index);
    _filterShops();
  }

  void updateSearch(String query) {
    state.value = state.value.copyWith(searchQuery: query);
    _filterShops();
  }

  void _filterShops() {
    // TODO: Implement filtering logic based on category and search
    // For now, just reload all shops
    loadShops();
  }

  void navigateToShopItems(ShopModel shop) {
    Get.toNamed(AppRoutes.SHOP_ITEMS, arguments: shop);
  }

  // Getters for UI
  List<ShopModel> get shops => state.value.shops;
  List<ShopCategoryModel> get categories => state.value.categories;
  int get selectedCategoryIndex => state.value.selectedCategoryIndex;
  String get searchQuery => state.value.searchQuery;
  bool get isLoading => state.value.isLoading;
  String? get error => state.value.error;
}
