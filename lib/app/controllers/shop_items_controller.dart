import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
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
  final RxDouble userCarbonBalance = 0.0.obs;
  final RxString searchQuery = ''.obs;
  final RxBool isPurchasing = false.obs;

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
          userBalance.value = result.value.point;
          userCarbonBalance.value = result.value.carbonPoint;
        case Error():
          logger.e('Failed to load user balance: ${result.error}');
          userBalance.value = 0;
          userCarbonBalance.value = 0.0;
      }
    } catch (e) {
      logger.e('Error loading user balance', error: e);
      userBalance.value = 0;
      userCarbonBalance.value = 0.0;
    }
  }

  Future<void> loadShopItems() async {
    try {
      logger.t('Loading shop items...');
      // Use the new API method to get items for a specific shop
      final result = await _shopRepository.getShopItemsByShopId(shop!.id);

      switch (result) {
        case Ok():
          items.value = result.value
              .map(
                (item) => item.copyWith(
                  shopName: shop!.name,
                ),
              )
              .toList();
          logger.d('Loaded ${items.length} shop items for shop ${shop!.id}');
          isLoading.value = false;
          error.value = '';
        case Error():
          isLoading.value = false;
          error.value = result.error.toString();
          logger.e('Failed to load shop items: ${result.error}');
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

  Future<Result<bool>> purchaseItem(ShopItemModel item) async {
    isPurchasing.value = true;

    final result = await _shopRepository.redeemItem(itemId: item.id);

    isPurchasing.value = false;
    logger.t('Purchasing item: ${item.id} for ${item.price} points');

    switch (result) {
      case Ok():
        logger.d('Successfully purchased item');
        userBalance.value -= item.price;
        userCarbonBalance.value = double.parse(
          (userCarbonBalance.value - item.carbonPrice).toStringAsFixed(2),
        );
        // Reload shop items to get updated stock count
        await loadShopItems();
        return const Result.ok(true);
      case Error():
        error.value = result.error.toString();
        logger.e('Failed to purchase item: ${result.error}');
        return result;
    }
  }

  bool canPurchase(ShopItemModel item) {
    return userBalance.value >= item.price &&
        userCarbonBalance.value >= item.carbonPrice;
  }

  void navigateToItemCatalogsPage() {
    Get.toNamed(
      AppRoutes.PDF_FROM_URL,
      arguments: {
        'url': ApiUrlHelper.getShopCatalogUrl(shop!.apiModel.id),
        'title': shopName,
      },
    );
  }

  // Getters for UI
  List<ShopItemModel> get filteredItems {
    if (searchQuery.value.isEmpty) {
      return items;
    }

    return items.where((item) {
      final name = item.name.toLowerCase();
      final description = item.description.toLowerCase();
      final query = searchQuery.value.toLowerCase();

      return name.contains(query) || description.contains(query);
    }).toList();
  }

  String get shopName {
    return shop?.name ?? 'Shop';
  }

  String get shopDescription {
    return shop?.description ?? '';
  }
}
