import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ShopItemsController extends GetxController {
  ShopItemsController({
    required ShopRepository shopRepository,
    required WalletRepository walletRepository,
  })  : _shopRepository = shopRepository,
        _walletRepository = walletRepository;

  final ShopRepository _shopRepository;
  final WalletRepository _walletRepository;

  // Reactive state
  final RxList<ShopItemModel> items = <ShopItemModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxInt userBalance = 0.obs;
  final RxString searchQuery = ''.obs;

  ShopModel? shop;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Get shop from arguments
    shop = Get.arguments as ShopModel?;
    // loads
    isLoading.value = true;
    await _loadUserBalance();
    await loadShopItems();
  }

  Future<void> _loadUserBalance() async {
    try {
      final result = await _walletRepository.fetchWalletBalance();

      switch (result) {
        case Ok():
          userBalance.value = result.value.coins;
        case Error():
          logger.e('Failed to load user balance: ${result.error}');
          userBalance.value = 0;
      }
    } catch (e) {
      logger.e('Error loading user balance', error: e);
      userBalance.value = 0;
    }
  }

  Future<void> loadShopItems() async {
    try {
      logger.t('Loading shop items...');

      if (shop != null) {
        // Use the new API method to get items for a specific shop
        final result = await _shopRepository.getShopItemsByShopId(shop!.id);

        switch (result) {
          case Ok():
            items.value = result.value;
            logger.d('Loaded ${items.length} shop items for shop ${shop!.id}');
            isLoading.value = false;
            error.value = '';
          case Error():
            isLoading.value = false;
            error.value = result.error.toString();
            logger.e('Failed to load shop items: ${result.error}');
        }
      } else {
        // Fallback to the old method if no shop is provided
        final result = await _shopRepository.getShopItemsCustom();

        switch (result) {
          case Ok():
            items.value = result.value;
            logger.d('Loaded ${items.length} shop items');
            isLoading.value = false;
            error.value = '';
          case Error():
            isLoading.value = false;
            error.value = result.error.toString();
            logger.e('Failed to load shop items: ${result.error}');
        }
      }
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
      logger.e('Error loading shop items', error: e);
    }
  }

  set selectedCategoryIndex(String query) {
    searchQuery.value = query;
  }

  void navigateToItemDetail(ShopItemModel item) {
    Get.toNamed(AppRoutes.SHOP_ITEM_DETAIL, arguments: item);
  }

  // Getters for UI
  List<ShopItemModel> get filteredItems {
    if (searchQuery.value.isEmpty) {
      return items;
    }

    return items.where((item) {
      final name = item.name.getLocalizedName().toLowerCase();
      final description = item.description.getLocalizedName().toLowerCase();
      final query = searchQuery.value.toLowerCase();

      return name.contains(query) || description.contains(query);
    }).toList();
  }

  String get shopName {
    return shop?.name.getLocalizedName() ?? 'Shop';
  }

  String get shopDescription {
    return shop?.description.getLocalizedName() ?? '';
  }
}
