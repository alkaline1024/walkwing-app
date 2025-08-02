import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/repositories/shop_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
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
  final RxInt userBalance = 0.obs;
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

      if (item == null) {
        logger.e('Item not found in arguments');
        error.value = 'Item not found';
        return;
      }

      logger.d('Loaded item: ${item!.id} - ${item!.name.getLocalizedName()}');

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

  Future<void> redeemItem() async {
    if (item == null) return;

    isRedeeming.value = true;

    try {
      final result = await _shopRepository.redeemItem(
        itemId: item!.id,
        price: item!.price,
      );

      switch (result) {
        case Ok():
          // Update user balance
          userBalance.value -= item!.price;

          // Show success dialog
          _showRedeemSuccessDialog();
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to redeem item: ${result.error}');

          // Show error dialog
          Get.dialog(
            AlertDialog(
              title: const Text('Error'),
              content: Text('Failed to redeem item: ${result.error}'),
              actions: [
                TextButton(
                  onPressed: () => Get.back,
                  child: const Text('OK'),
                ),
              ],
            ),
          );
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error redeeming item', error: e);

      Get.dialog(
        AlertDialog(
          title: const Text('Error'),
          content: Text('Failed to redeem item: $e'),
          actions: [
            TextButton(
              onPressed: () => Get.back,
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } finally {
      isRedeeming.value = false;
    }
  }

  void _showRedeemSuccessDialog() {
    Get.dialog(
      _RedeemSuccessDialog(
        itemName: item?.name.getLocalizedName() ?? 'Item',
        onGoToBackpack: () {
          Get.back(); // Close dialog
          Get.back(); // Go back to previous page
          // TODO: Navigate to backpack page
        },
        onUseNow: () {
          Get.back(); // Close dialog
          Get.back(); // Go back to previous page
          // TODO: Implement use now functionality
        },
        onBackToShop: () {
          Get.back(); // Close dialog
          Get.back(); // Go back to previous page
        },
      ),
      barrierDismissible: false,
    );
  }

  void showRedeemConfirmationDialog() {
    if (item == null) return;

    Get.dialog(
      _RedeemConfirmationDialog(
        itemName: item!.name.getLocalizedName(),
        itemPrice: item!.price,
        onConfirm: () {
          Get.back(); // Close dialog
          redeemItem();
        },
        onCancel: () => Get.back,
      ),
    );
  }

  // Getters for UI
  bool get canRedeem => item != null && userBalance.value >= (item?.price ?? 0);
  String get itemName => item?.name.getLocalizedName() ?? 'Item';
  String get itemDescription =>
      item?.description.getLocalizedName() ?? 'No description available';
  int get itemPrice => item?.price ?? 0;
  String get shopName => item?.shopName.getLocalizedName() ?? 'Shop';
  String get dateRange => '28 May 2025 - 29 May 2025'; // TODO: Get from API
}

class _RedeemConfirmationDialog extends StatelessWidget {
  const _RedeemConfirmationDialog({
    required this.itemName,
    required this.itemPrice,
    required this.onConfirm,
    required this.onCancel,
  });

  final String itemName;
  final int itemPrice;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1F292B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Confirm Redemption',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                Text(
                  itemName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$itemPrice \$WW Coins',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF01DF71),
                      foregroundColor: const Color(0xFF010516),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Confirm',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFF7F9FB),
                      side: const BorderSide(color: Color(0xFFD1D5DC)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RedeemSuccessDialog extends StatelessWidget {
  const _RedeemSuccessDialog({
    required this.itemName,
    required this.onGoToBackpack,
    required this.onUseNow,
    required this.onBackToShop,
  });

  final String itemName;
  final VoidCallback onGoToBackpack;
  final VoidCallback onUseNow;
  final VoidCallback onBackToShop;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1F292B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Redeem Successful',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 32),
            const Icon(
              Icons.check_circle,
              color: Color(0xFF00A43B),
              size: 96,
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onGoToBackpack,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF01DF71),
                          foregroundColor: const Color(0xFF010516),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'Go to Backpack',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onUseNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF01DF71),
                          foregroundColor: const Color(0xFF010516),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'Use Now',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: onBackToShop,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFF7F9FB),
                      side: const BorderSide(color: Color(0xFFD1D5DC)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Back to Shop',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
