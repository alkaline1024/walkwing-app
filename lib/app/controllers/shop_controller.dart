import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/banner_repository.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart'
    as enums;
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ShopController extends GetxController {
  ShopController({
    required ShopRepository shopRepository,
    required BannerRepository bannerRepository,
  })  : _shopRepository = shopRepository,
        _bannerRepository = bannerRepository;

  final ShopRepository _shopRepository;
  final BannerRepository _bannerRepository;

  // Reactive state
  final RxBool _isLoading = false.obs;
  final RxnString _error = RxnString();
  final RxString _searchQuery = ''.obs;
  final RxString _selectedProvince = ''.obs;
  final RxInt _selectedCategoryIndex = 0.obs;
  final RxList<enums.ShopPublicViewCategories> _categories =
      <enums.ShopPublicViewCategories>[].obs;
  final RxList<ShopModel> _shops = <ShopModel>[].obs;

  // Banner state
  final RxList<Banner> banners = <Banner>[].obs;
  final RxBool bannersLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    _isLoading.value = true;
    await Future.wait([
      loadShops(),
      _fetchBanners(),
    ]);
    _categories.value = _shopRepository.getCategories(_shops);
  }

  Future<void> _fetchBanners() async {
    bannersLoading.value = true;
    final result = await _bannerRepository.getBanners();
    switch (result) {
      case Ok<List<Banner>>():
        banners.value = result.value;
      case Error<List<Banner>>():
        logger.e('Failed to fetch banners', error: result.error);
        banners.clear();
    }
    bannersLoading.value = false;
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

  set selectedProvince(String province) {
    _selectedProvince.value = province;
  }

  void navigateToShopItems(ShopModel shop) {
    Get.toNamed(AppRoutes.SHOP_ITEMS, arguments: shop);
  }

  // Getters for UI

  List<ShopModel> get filteredShops {
    // 1) Filter by selected category (index 0 = All)
    List<ShopModel> filteredShops;
    if (_selectedCategoryIndex.value == 0) {
      filteredShops = _shops;
    } else {
      // if not ALL (index 0) then reduce index by 1 to get actually category index
      final idx = _selectedCategoryIndex.value - 1;
      if (idx < 0 || idx >= _categories.length) {
        filteredShops = _shops;
      } else {
        final selectedCategory = _categories[idx];
        filteredShops = _shops.where((shop) {
          final cats =
              shop.apiModel.categories.cast<enums.ShopPublicViewCategories>();
          return cats.contains(selectedCategory);
        }).toList();
      }
    }

    // 2) Filter by province
    if (_selectedProvince.value.isNotEmpty) {
      filteredShops = filteredShops.where((shop) {
        return shop.provinces.contains(_selectedProvince.value);
      }).toList();
    }

    // 3) Then filter by search query
    if (searchQuery.isEmpty) {
      return filteredShops;
    }

    final query = searchQuery.toLowerCase();
    return filteredShops.where((shop) {
      final name = shop.name.toLowerCase();
      final description = shop.description.toLowerCase();
      return name.contains(query) || description.contains(query);
    }).toList();
  }

  // Category list for UI display including the default "All" at index 0
  List<String> get categoryDisplayNames {
    final names = <String>['All', ..._categories.map((c) => c.value ?? c.name)];
    return names;
  }

  List<enums.ShopPublicViewCategories> get categories => _categories;
  int get selectedCategoryIndex => _selectedCategoryIndex.value;
  String get searchQuery => _searchQuery.value;
  String get selectedProvince => _selectedProvince.value;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;

  List<String> get availableProvinces {
    final provinces = _shops.expand((shop) => shop.provinces).toSet().toList()
      ..sort();
    return provinces;
  }
}
