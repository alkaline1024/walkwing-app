import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart'
    as enums;
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ShopController extends GetxController {
  ShopController({
    required ShopRepository shopRepository,
  }) : _shopRepository = shopRepository;

  final ShopRepository _shopRepository;

  // Reactive state
  final RxBool _isLoading = false.obs;
  final RxnString _error = RxnString();
  final RxString _searchQuery = ''.obs;
  final RxInt _selectedCategoryIndex = 0.obs;
  final RxList<enums.ShopPublicViewCategories> _categories =
      <enums.ShopPublicViewCategories>[].obs;
  final RxList<ShopModel> _shops = <ShopModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    _isLoading.value = true;
    // Load shops
    await loadShops();
    // Load categories
    _categories.value = _shopRepository.getCategories(_shops);
  }

  Future<void> loadShops() async {
    try {
      final result = await _shopRepository.getShops();

      switch (result) {
        case Ok():
          // set shop value and add image url to each shop
          _shops.value = result.value
              .map(
                (shop) => shop.copyWith(
                  imageUrl: ApiUrlHelper.getShopImageUrl(shop.id),
                ),
              )
              .toList();
          logger.d('shop $_shops');
          _isLoading.value = false;
          _error.value = null;
        case Error():
          _isLoading.value = false;
          _error.value = result.error.toString();
          logger.e('Failed to load shops: ${result.error}');
      }
    } catch (e) {
      _error.value = e.toString();
      logger.e('Error loading shops', error: e);
    }
  }

  set selectedCategoryIndex(int index) {
    _selectedCategoryIndex.value = index;
  }

  set searchQuery(String query) {
    _searchQuery.value = query;
  }

  void navigateToShopItems(ShopModel shop) {
    Get.toNamed(AppRoutes.SHOP_ITEMS, arguments: shop);
  }

  // Getters for UI

  List<ShopModel> get filteredShops {
    if (searchQuery.isEmpty) {
      return _shops;
    }

    return _shops.where((shop) {
      final name = shop.name.getLocalizedName().toLowerCase();
      final description = shop.description.getLocalizedName().toLowerCase();
      final query = searchQuery.toLowerCase();

      return name.contains(query) || description.contains(query);
    }).toList();
  }

  List<enums.ShopPublicViewCategories> get categories => _categories;
  int get selectedCategoryIndex => _selectedCategoryIndex.value;
  String get searchQuery => _searchQuery.value;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
}
