import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ShopItemDetailController extends GetxController {
  ShopItemDetailController({
    required ShopRepository shopRepository,
    required WalletRepository walletRepository,
  })  : _shopRepository = shopRepository,
        _walletRepository = walletRepository;

  final ShopRepository _shopRepository;
  final WalletRepository _walletRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxInt userPointBalance = 0.obs;
  final RxDouble userCarbonBalance = 0.0.obs;
  final RxBool isRedeeming = false.obs;

  ShopItemModel? item;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      // Get item from arguments
      item = Get.arguments as ShopItemModel?;
      logger.d('item: $item');

      if (item == null) {
        logger.e('Item not found in arguments');
        error.value = 'Item not found';
        return;
      }

      logger.d('Loaded item: ${item!.id} - ${item!.name}');

      // Load user balance
      await _loadUserBalance();
    } catch (e) {
      logger.e('Error loading initial data', error: e);
      error.value = 'Failed to load item details: $e';
    }
  }

  Future<void> _loadUserBalance() async {
    try {
      final result = await _walletRepository.fetchWalletBalance();

      switch (result) {
        case Ok():
          userPointBalance.value = result.value.point;
          userCarbonBalance.value = result.value.carbonPoint;
        case Error():
          logger.e('Failed to load user balance: ${result.error}');
          userPointBalance.value = 0;
          userCarbonBalance.value = 0.0;
      }
    } catch (e) {
      logger.e('Error loading user balance', error: e);
      userPointBalance.value = 0;
      userCarbonBalance.value = 0.0;
    }
  }

  Future<Result<bool>> redeemItem() async {
    isRedeeming.value = true;

    final result = await _shopRepository.redeemItem(
      itemId: item!.id,
    );

    isRedeeming.value = false;
    logger.t('Redeeming item: ${item!.id} for ${item!.price} points');
    switch (result) {
      case Ok():
        logger.d('Successfully redeemed item');
        userPointBalance.value -= item!.price;
        userCarbonBalance.value = double.parse(
            (userCarbonBalance.value - item!.carbonPrice).toStringAsFixed(2));
        return const Result.ok(true);
      case Error():
        error.value = result.error.toString();
        logger.e('Failed to redeem item: ${result.error}');
        return result;
    }
  }

  // Getters for UI
  bool get canRedeem =>
      item != null &&
      (userPointBalance.value >= item!.price &&
          userCarbonBalance.value >= item!.carbonPrice);
  String get itemName => item?.name ?? 'Item';
  String get itemDescription => item?.description ?? 'No description available';
  int get itemPrice => item?.price ?? 0;
  double get itemCarbonPrice => item?.carbonPrice ?? 0;
  String get shopName => item?.shopName.getLocalizedName() ?? 'Shop name';
  String get dateRange =>
      '28 May 2025 - 29 May 2025'; // TODO(cotton): Get from API
}
