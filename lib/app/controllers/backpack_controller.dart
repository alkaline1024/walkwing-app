import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/repositories/backpack_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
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
  final RxList<BackpackItemModel> items = <BackpackItemModel>[].obs;
  final RxList<BackpackItemModel> filteredItems = <BackpackItemModel>[].obs;
  final Rxn<RequestToScanResponseModel> requestToScanResponse =
      Rxn<RequestToScanResponseModel>();
  final RxBool isLoading = false.obs;
  final RxBool isRequestingToScan = false.obs;
  final RxString error = ''.obs;
  final RxString requestToScanError = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedRedeemMethod = ''.obs;
  final RxString selectedShippingStatus = ''.obs;

  // Pagination
  final RxInt currentPage = 1.obs;
  final RxBool hasMoreItems = true.obs;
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
    ever(items, (_) {
      _updateFilteredItems();
    });

    loadBackpackItems();
    scrollController.addListener(_onScroll);
  }

  /// Update filtered items based on current filters
  void _updateFilteredItems() {
    var filtered = items.toList();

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

    filteredItems.assignAll(filtered);
  }

  void _onScroll() {
    if (!hasMoreItems.value || isLoading.value) return;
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
      currentPage.value = 1;
      hasMoreItems.value = true;
      items.clear();
    }

    if (!hasMoreItems.value) return;

    isLoading.value = true;
    error.value = '';

    try {
      final result = await _backpackRepository.getUserBackpackShopItems(
        page: currentPage.value,
      );

      switch (result) {
        case Ok():
          final newItems = result.value;
          if (refresh) {
            items.assignAll(newItems);
          } else {
            items.addAll(newItems);
          }

          // Check if we have more items
          hasMoreItems.value = newItems.length >= pageSize;
          if (hasMoreItems.value) {
            currentPage.value++;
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

  /// Refresh backpack items
  Future<void> refreshItems() async {
    await loadBackpackItems(refresh: true);
  }

  /// Load more items (for pagination)
  Future<void> loadMoreItems() async {
    await loadBackpackItems();
  }

  /// Get unique redeem methods for filter dropdown
  List<String> get availableRedeemMethods {
    final methods = items.map((item) => item.redeemMethod).toSet().toList()
      ..sort();
    return methods;
  }

  /// Get unique shipping statuses for filter dropdown
  List<String> get availableShippingStatuses {
    final statuses = items.map((item) => item.shippingStatus).toSet().toList()
      ..sort();
    return statuses;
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
          final index = items.indexWhere((item) => item.id == itemId);
          if (index != -1) {
            items[index] = result.value;
          }
          logger.d('Successfully requested to redeem item: $itemId');

          // Refresh Backpack Item Detail Page
          refreshBackpackItemDetailPage(result.value);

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
          final index = items.indexWhere((item) => item.id == itemId);
          if (index != -1) {
            items[index] = result.value;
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

  /// Refresh backpack item detail page
  void refreshBackpackItemDetailPage(BackpackItemModel item) {
    Get.offNamed(
      AppRoutes.BACKPACK_ITEM_DETAIL,
      arguments: item,
      preventDuplicates: false,
    );
  }

  /// Get item by ID
  BackpackItemModel? getItemById(String id) {
    try {
      return items.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Check if user address is filled
  bool isUserAddressFilled() {
    return _userRepository.isUserAddressFilled();
  }
}
