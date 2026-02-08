import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/repositories/backpack_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class BackpackController extends GetxController {
  BackpackController({
    required BackpackRepository backpackRepository,
    required UserRepository userRepository,
  })  : _backpackRepository = backpackRepository,
        _userRepository = userRepository;

  final BackpackRepository _backpackRepository;
  final UserRepository _userRepository;

  // Reactive state
  final RxList<BackpackItemModel> shopItems = <BackpackItemModel>[].obs;
  final RxList<BackpackItemModel> filteredShopItems = <BackpackItemModel>[].obs;
  final RxList<BackpackGashaponRewardModel> gashaponRewards =
      <BackpackGashaponRewardModel>[].obs;
  final RxList<BackpackGashaponRewardModel> filteredGashaponRewards =
      <BackpackGashaponRewardModel>[].obs;
  final Rxn<RequestToScanResponseModel> requestToScanResponse =
      Rxn<RequestToScanResponseModel>();
  final Rxn<BackpackGashaponRewardModel> selectedReward =
      Rxn<BackpackGashaponRewardModel>();
  final RxBool isLoading = false.obs;
  final RxBool isRequestingToScan = false.obs;
  final RxString error = ''.obs;
  final RxString requestToScanError = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedRedeemMethod = ''.obs;
  final RxString selectedShippingStatus = ''.obs;
  final RxString selectedBackpackItemType = 'Shop Item'.obs;

  // Available backpack item types
  final List<String> availableBackpackItemTypes = [
    'Shop Item',
    'Gashapon Reward',
  ];

  // Pagination
  final RxInt currentShopItemPage = 1.obs;
  final RxInt currentGashaponRewardPage = 1.obs;
  final RxBool hasMoreShopItems = true.obs;
  final RxBool hasMoreGashaponRewards = true.obs;
  static const int pageSize = 20;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();

    // Set up listeners for filtering - only listen to filter variables, not items
    everAll([searchQuery, selectedRedeemMethod, selectedShippingStatus], (_) {
      _updateFilteredItems();
    });

    // Listen to items changes separately to update filtered items
    ever(shopItems, (_) {
      _updateFilteredItems();
    });

    ever(gashaponRewards, (_) {
      _updateFilteredItems();
    });

    final reward = Get.arguments as BackpackGashaponRewardModel?;
    if (reward != null) {
      // If opened from backpack reward detail, switch to gashapon reward tab
      selectedBackpackItemType.value = 'Gashapon Reward';
      loadBackpackGashaponRewards();
    } else {
      loadBackpackItems();
    }
    scrollController.addListener(_onScroll);
  }

  /// Update filtered items based on current filters
  void _updateFilteredItems() {
    // Shop Items filtering
    if (selectedBackpackItemType.value == 'Shop Item') {
      var filtered = shopItems.toList();

      // Apply search filter
      if (searchQuery.value.isNotEmpty) {
        filtered = filtered.where((item) {
          final query = searchQuery.value.toLowerCase();
          return item.itemName.toLowerCase().contains(query) ||
              item.itemDescription.toLowerCase().contains(query) ||
              item.shopNameDisplay.toLowerCase().contains(query);
        }).toList();
      }

      // Apply redeem method filter
      if (selectedRedeemMethod.value.isNotEmpty) {
        filtered = filtered.where((item) {
          return item.redeemMethod == selectedRedeemMethod.value;
        }).toList();
      }

      // Apply shipping status filter
      if (selectedShippingStatus.value.isNotEmpty) {
        filtered = filtered.where((item) {
          return item.shippingStatus == selectedShippingStatus.value;
        }).toList();
      }

      filteredShopItems.assignAll(filtered);
    }
    // Gashapon Rewards filtering
    else {
      var filtered = gashaponRewards.toList();

      // Apply search filter
      if (searchQuery.value.isNotEmpty) {
        filtered = filtered.where((item) {
          final query = searchQuery.value.toLowerCase();
          return item.itemName.toLowerCase().contains(query) ||
              item.itemDescription.toLowerCase().contains(query) ||
              item.gashaponMachineNameDisplay.toLowerCase().contains(query);
        }).toList();
      }

      // Apply redeem method filter
      if (selectedRedeemMethod.value.isNotEmpty) {
        filtered = filtered.where((item) {
          return item.redeemMethod == selectedRedeemMethod.value;
        }).toList();
      }

      // Apply shipping status filter
      if (selectedShippingStatus.value.isNotEmpty) {
        filtered = filtered.where((item) {
          return item.shippingStatus == selectedShippingStatus.value;
        }).toList();
      }

      filteredGashaponRewards.assignAll(filtered);
    }
  }

  void _onScroll() {
    // For pagination - load more items when reaching the bottom
    // check which type is selected
    if (selectedBackpackItemType.value == 'Shop Item') {
      if (!hasMoreShopItems.value || isLoading.value) return;
    }
    // check which type is selected
    else {
      if (!hasMoreGashaponRewards.value || isLoading.value) return;
    }

    if (!scrollController.hasClients) return;

    try {
      final position = scrollController.position;
      if (scrollController.offset >= position.maxScrollExtent &&
          !position.outOfRange) {
        loadMoreItems();
      }
    } catch (_) {
      // Ignore if position not ready
    }
  }

  @override
  void onClose() {
    scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.onClose();
  }

  /// Load backpack items from API
  Future<void> loadBackpackItems({bool refresh = false}) async {
    // Prevent multiple simultaneous calls
    if (isLoading.value) return;

    if (refresh) {
      currentShopItemPage.value = 1;
      hasMoreShopItems.value = true;
      shopItems.clear();
    }

    if (!hasMoreShopItems.value) return;

    isLoading.value = true;
    error.value = '';

    try {
      final result = await _backpackRepository.getUserBackpackShopItems(
        page: currentShopItemPage.value,
      );

      switch (result) {
        case Ok():
          final newItems = result.value;
          if (refresh) {
            shopItems.assignAll(newItems);
          } else {
            shopItems.addAll(newItems);
          }

          // Check if we have more items
          hasMoreShopItems.value = newItems.length >= pageSize;
          if (hasMoreShopItems.value) {
            currentShopItemPage.value++;
          }

          logger.d('Loaded ${newItems.length} backpack items');
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load backpack items: ${result.error}');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading backpack items', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Load backpack gashapon rewards from API
  Future<void> loadBackpackGashaponRewards({bool refresh = false}) async {
    // Prevent multiple simultaneous calls
    if (isLoading.value) return;

    if (refresh) {
      currentGashaponRewardPage.value = 1;
      hasMoreGashaponRewards.value = true;
      gashaponRewards.clear();
    }

    if (!hasMoreGashaponRewards.value) return;

    isLoading.value = true;
    error.value = '';

    try {
      final result = await _backpackRepository.getUserBackpackGashaponRewards(
        page: currentGashaponRewardPage.value,
      );

      switch (result) {
        case Ok():
          final newRewards = result.value;
          if (refresh) {
            gashaponRewards.assignAll(newRewards);
          } else {
            gashaponRewards.addAll(newRewards);
          }

          // Check if we have more rewards
          hasMoreGashaponRewards.value = newRewards.length >= pageSize;
          if (hasMoreGashaponRewards.value) {
            currentGashaponRewardPage.value++;
          }

          logger.d('Loaded ${newRewards.length} backpack gashapon rewards');
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load backpack gashapon rewards: ${result.error}');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading backpack gashapon rewards', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh backpack items
  Future<void> refreshItems() async {
    // Refresh based on selected item type
    if (selectedBackpackItemType.value == 'Shop Item') {
      await loadBackpackItems(refresh: true);
    } else {
      await loadBackpackGashaponRewards(refresh: true);
    }
  }

  /// Load more items (for pagination)
  Future<void> loadMoreItems() async {
    // Load more based on selected item type
    if (selectedBackpackItemType.value == 'Shop Item') {
      await loadBackpackItems();
    } else {
      await loadBackpackGashaponRewards();
    }
  }

  /// Get unique redeem methods for filter dropdown
  List<String> get availableRedeemMethods {
    // Get redeem methods based on selected item type
    if (selectedBackpackItemType.value == 'Shop Item') {
      final methods =
          shopItems.map((item) => item.redeemMethod).toSet().toList()..sort();
      return methods;
    } else {
      final methods = gashaponRewards
          .map((reward) => reward.redeemMethod)
          .toSet()
          .toList()
        ..sort();
      return methods;
    }
  }

  /// Get unique shipping statuses for filter dropdown
  List<String> get availableShippingStatuses {
    // Get shipping statuses based on selected item type
    if (selectedBackpackItemType.value == 'Shop Item') {
      final statuses =
          shopItems.map((item) => item.shippingStatus).toSet().toList()..sort();
      return statuses;
    } else {
      final statuses = gashaponRewards
          .map((reward) => reward.shippingStatus)
          .toSet()
          .toList()
        ..sort();
      return statuses;
    }
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedRedeemMethod.value = '';
    selectedShippingStatus.value = '';
  }

  /// Request to self redeem a shop item
  Future<void> requestToRedeemBackpackShopItem(String itemId) async {
    try {
      final result =
          await _backpackRepository.requestToRedeemBackpackShopItem(itemId);

      switch (result) {
        case Ok():
          // Update the item in the list
          final index = shopItems.indexWhere((item) => item.id == itemId);
          if (index != -1) {
            shopItems[index] = result.value;
          }
          logger.d('Successfully requested to redeem item: $itemId');

          // Refresh home page data
          if (Get.isRegistered<HomeController>()) {
            await Get.find<HomeController>().fetchAll();
          }

        case Error():
          error.value = result.error.toString();
          logger.e('Failed to request to redeem item: ${result.error}');

          // Show error message
          Get.snackbar(
            'Error',
            'Failed to request to redeem item: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error request to redeem item', error: e);

      Get.snackbar(
        'Error',
        'Failed to request to redeem item: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Request to scan a shop item QR code
  Future<void> requestToScanBackpackShopItem(String itemId) async {
    isRequestingToScan.value = true;
    requestToScanError.value = '';

    try {
      final result =
          await _backpackRepository.requestToScanBackpackShopItem(itemId);

      switch (result) {
        case Ok():
          // Update the request to scan response value
          requestToScanResponse.value = result.value;
          logger.d('Successfully requested qr code scan for item: $itemId');
        case Error():
          requestToScanError.value = result.error.toString();
          logger.e('Failed to request qr code scan for item: ${result.error}');
      }
    } catch (e) {
      requestToScanError.value = e.toString();
      logger.e('Error requesting qr code scan for item: $itemId', error: e);
    } finally {
      isRequestingToScan.value = false;
    }
  }

  /// Request to ship a shop item
  Future<Result<BackpackItemModel>> requestToShipBackpackShopItem(
    String itemId,
  ) async {
    final addr = Address.fromJson(
      _userRepository.user?.address as Map<String, dynamic>,
    );

    final name = _userRepository.user?.firstName as String;
    final phone = _userRepository.user?.phone as String;
    final addrRequestBody = Address(
      country: addr.country,
      city: addr.city,
      state: addr.state,
      zipCode: addr.zipCode,
      address1: addr.address1,
      address2: addr.address2,
    );

    try {
      final result = await _backpackRepository.requestToShipBackpackShopItem(
        itemId,
        name: name,
        phone: phone,
        address: addrRequestBody,
      );

      switch (result) {
        case Ok():
          // Update the item in the list
          final index = shopItems.indexWhere((item) => item.id == itemId);
          if (index != -1) {
            shopItems[index] = result.value;
          }
          logger.d('Successfully request to ship item: $itemId');

          return result;
        case Error():
          logger.e('Failed to request to ship item: ${result.error}');

          // Show error message
          Get.snackbar(
            'Error',
            'Failed to request to ship item: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
          );

          return Result.error(Exception('Failed to request to ship item'));
      }
    } catch (e) {
      logger.e('Error shipping item: $itemId', error: e);
      Get.snackbar(
        'Error',
        'Failed to request to ship item: $e',
        snackPosition: SnackPosition.BOTTOM,
      );

      return Result.error(Exception('Failed to request to ship item'));
    }
  }

  /// Request to redeem a gashapon reward
  Future<void> requestToRedeemBackpackGashaponReward(String rewardId) async {
    try {
      final result =
          await _backpackRepository.requestToRedeemBackpackGashaponReward(
        rewardId,
      );

      switch (result) {
        case Ok():
          // Update the reward in the list
          final index =
              gashaponRewards.indexWhere((reward) => reward.id == rewardId);
          if (index != -1) {
            gashaponRewards[index] = result.value;
          }
          logger
              .d('Successfully requested to redeem gashapon reward: $rewardId');

          // Refresh Backpack Item Detail Page
          refreshBackpackRewardDetailPage(result.value);

        case Error():
          error.value = result.error.toString();
          logger.e(
              'Failed to request to redeem gashapon reward: ${result.error}');

          // Show error message
          Get.snackbar(
            'Error',
            'Failed to request to redeem gashapon reward: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error request to redeem gashapon reward', error: e);

      Get.snackbar(
        'Error',
        'Failed to request to redeem gashapon reward: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Request to scan a gashapon reward QR code
  Future<void> requestToScanBackpackGashaponReward(
    String rewardId,
  ) async {
    isRequestingToScan.value = true;
    requestToScanError.value = '';

    try {
      final result =
          await _backpackRepository.requestToScanBackpackGashaponReward(
        rewardId,
      );

      switch (result) {
        case Ok():
          // Update the request to scan response value
          requestToScanResponse.value = result.value;
          logger.d(
              'Successfully requested qr code scan for gashapon reward: $rewardId');
        case Error():
          requestToScanError.value = result.error.toString();
          logger.e(
              'Failed to request qr code scan for gashapon reward: ${result.error}');
      }
    } catch (e) {
      requestToScanError.value = e.toString();
      logger.e('Error requesting qr code scan for gashapon reward: $rewardId',
          error: e);
    } finally {
      isRequestingToScan.value = false;
    }
  }

  /// Request to ship a gashapon reward
  Future<Result<BackpackGashaponRewardModel>>
      requestToShipBackpackGashaponReward(
    String rewardId,
  ) async {
    final addr = Address.fromJson(
      _userRepository.user?.address as Map<String, dynamic>,
    );

    final name = _userRepository.user?.firstName as String;
    final phone = _userRepository.user?.phone as String;
    final addrRequestBody = Address(
      country: addr.country,
      city: addr.city,
      state: addr.state,
      zipCode: addr.zipCode,
      address1: addr.address1,
      address2: addr.address2,
    );

    try {
      final result =
          await _backpackRepository.requestToShipBackpackGashaponReward(
        rewardId,
        name: name,
        phone: phone,
        address: addrRequestBody,
      );

      switch (result) {
        case Ok():
          // Update the reward in the list
          final index =
              gashaponRewards.indexWhere((reward) => reward.id == rewardId);
          if (index != -1) {
            gashaponRewards[index] = result.value;
          }
          logger.d('Successfully request to ship gashapon reward: $rewardId');

          return result;
        case Error():
          logger
              .e('Failed to request to ship gashapon reward: ${result.error}');

          // Show error message
          Get.snackbar(
            'Error',
            'Failed to request to ship gashapon reward: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
          );

          return Result.error(
              Exception('Failed to request to ship gashapon reward'));
      }
    } catch (e) {
      logger.e('Error shipping gashapon reward: $rewardId', error: e);
      Get.snackbar(
        'Error',
        'Failed to request to ship gashapon reward: $e',
        snackPosition: SnackPosition.BOTTOM,
      );

      return Result.error(
          Exception('Failed to request to ship gashapon reward'));
    }
  }

  /// Refresh backpack item detail page
  void refreshBackpackItemDetailPage(BackpackItemModel item) {
    Get.offNamed(
      AppRoutes.BACKPACK_ITEM_DETAIL,
      arguments: item,
      preventDuplicates: false,
    );
  }

  /// Refresh backpack gashapon reward detail page
  void refreshBackpackRewardDetailPage(
    BackpackGashaponRewardModel reward,
  ) {
    selectedReward.value = reward;
  }

  Future<void> onItemTypeSelect(String itemType) async {
    selectedBackpackItemType.value = itemType;

    // Clear filters
    clearFilters();

    // Force recalculate filtered items for the new tab,
    // since clearFilters() may not trigger everAll listener
    // if values were already empty from a previous tab switch.
    _updateFilteredItems();

    // Load items based on selected type
    if (itemType == 'Shop Item') {
      if (shopItems.isEmpty) {
        await loadBackpackItems();
      }
    } else {
      if (gashaponRewards.isEmpty) {
        await loadBackpackGashaponRewards();
      }
    }
  }

  /// Get item by ID
  BackpackItemModel? getItemById(String id) {
    try {
      return shopItems.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get gashapon reward by ID
  BackpackGashaponRewardModel? getGashaponRewardById(String id) {
    try {
      return gashaponRewards.firstWhere((reward) => reward.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Check if user address is filled
  bool isUserAddressFilled() {
    return _userRepository.isUserAddressFilled();
  }
}
