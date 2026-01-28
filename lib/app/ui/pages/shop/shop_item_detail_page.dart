/// ShopItemDetailPage displays the shop item detail UI as designed in Figma
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/shop_item_detail_controller.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';

export 'shop_item_detail_page.dart';

class ShopItemDetailPage extends GetView<ShopItemDetailController> {
  const ShopItemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      title: 'Item Detail',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _ItemImage(),
                  _ItemDetails(),
                ],
              ),
            ),
          ),
          _RedeemBar(),
        ],
      ),
    );
  }
}

class _ItemImage extends GetView<ShopItemDetailController> {
  const _ItemImage();

  @override
  Widget build(BuildContext context) {
    final item = controller.item;
    if (item == null) return const SizedBox.shrink();
    return SizedBox(
      width: double.infinity,
      height: 329.5,
      child: item.imageUrl.isNotEmpty
          ? Image.network(
              item.imageUrl,
              width: double.infinity,
              height: 329.5,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 329.5,
                  color: Colors.grey[800],
                  child: const Icon(
                    LucideIcons.archive,
                    color: Colors.white,
                    size: 80,
                  ),
                );
              },
            )
          : Container(
              width: double.infinity,
              height: 329.5,
              color: Colors.grey[800],
              child: const Icon(
                LucideIcons.archive,
                color: Colors.white,
                size: 80,
              ),
            ),
    );
  }
}

class _ItemDetails extends GetView<ShopItemDetailController> {
  const _ItemDetails();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          _ItemNameAndDescription(),
          _ItemPrice(),
          _ItemDateRange(),
          _ItemLocation(),
        ],
      ),
    );
  }
}

class _ItemNameAndDescription extends GetView<ShopItemDetailController> {
  const _ItemNameAndDescription();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          controller.itemName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          controller.itemDescription,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _ItemPrice extends GetView<ShopItemDetailController> {
  const _ItemPrice();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          LucideIcons.coins,
          color: context.theme.colorScheme.primary,
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          controller.itemPrice == 0 && controller.itemCarbonPrice == 0
              ? 'FREE'
              : controller.itemPrice > 0
                  ? '${controller.itemPrice} \$WW Points'
                  : '${controller.itemCarbonPrice} \$CC Points',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _ItemDateRange extends GetView<ShopItemDetailController> {
  const _ItemDateRange();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          LucideIcons.calendar,
          color: context.theme.colorScheme.primary,
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          controller.dateRange,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _ItemLocation extends GetView<ShopItemDetailController> {
  const _ItemLocation();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          LucideIcons.mapPin,
          color: context.theme.colorScheme.primary,
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          controller.shopName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _RedeemBar extends GetView<ShopItemDetailController> {
  const _RedeemBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1F292B),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: const Column(
        children: [
          _BalanceAndCost(),
          SizedBox(height: 16),
          _RedeemButton(),
        ],
      ),
    );
  }
}

class _BalanceAndCost extends GetView<ShopItemDetailController> {
  const _BalanceAndCost();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              children: [
                const TextSpan(
                  text: 'Balance ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: controller.itemCarbonPrice > 0
                      ? formatCarbonPoint(controller.userCarbonBalance.value)
                      : formatWalkWingPoint(controller.userPointBalance.value),
                  style: TextStyle(
                    color: context.theme.colorScheme.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: (controller.itemCarbonPrice > 0)
                      ? r' $CC Points'
                      : r' $WW Points',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          RichText(
            text: TextSpan(
              children: [
                if (controller.itemPrice == 0 &&
                    controller.itemCarbonPrice == 0)
                  const TextSpan(
                    text: 'FREE',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                else ...[
                  const TextSpan(
                    text: 'Cost ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: controller.itemPrice > 0
                        ? '${controller.itemPrice}'
                        : '${controller.itemCarbonPrice}',
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: (controller.itemPrice > 0)
                        ? r' $WW Points'
                        : r' $CC Points',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RedeemButton extends GetView<ShopItemDetailController> {
  const _RedeemButton();

  void showRedeemConfirmationDialog(ShopItemModel? item) {
    if (item == null) return;

    Get.dialog(
      _RedeemConfirmationDialog(
        itemName: item.name,
        itemPrice: item.price,
        carbonPrice: item.carbonPrice,
        onConfirm: () {
          Get.back(); // Close dialog
          controller.redeemItem().then((result) {
            switch (result) {
              case Ok():
                showRedeemSuccessDialog(item);
              case Error():
                showRedeemErrorDialog(extractErrorDetail(result.error));
            }
          });
        },
        onCancel: () async => Get.back(),
      ),
    );
  }

  void showRedeemErrorDialog(String error) {
    // Show error dialog
    Get.dialog(
      AlertDialog(
        title: const Text('Error'),
        content: Text('Failed to redeem item: $error'),
        actions: [
          TextButton(
            onPressed: () => Get.back<void>(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void showRedeemSuccessDialog(ShopItemModel? item) {
    Get.dialog(
      _RedeemSuccessDialog(
        itemName: item?.name ?? 'Successfully Redeemed Item',
        onGoToBackpack: () => Get.offAllNamed(AppRoutes.BACKPACK),
        onUseNow: () => Get.back<void>(), // TODO(cotton): Implement use now
        onBackToShop: () => Get.offAllNamed(AppRoutes.SHOP),
      ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Obx(
        () => ElevatedButton(
          onPressed: controller.canRedeem && !controller.isRedeeming.value
              ? () => showRedeemConfirmationDialog(controller.item)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: context.theme.colorScheme.primary,
            foregroundColor: context.theme.colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: controller.isRedeeming.value
              ? SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      context.theme.colorScheme.onPrimary,
                    ),
                  ),
                )
              : const Text(
                  'Redeem',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                  ),
                ),
        ),
      ),
    );
  }
}

// dialogs

class _RedeemConfirmationDialog extends StatelessWidget {
  const _RedeemConfirmationDialog({
    required this.itemName,
    required this.itemPrice,
    required this.carbonPrice,
    required this.onConfirm,
    required this.onCancel,
  });

  final String itemName;
  final int itemPrice;
  final double carbonPrice;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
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
                  itemPrice == 0 && carbonPrice == 0
                      ? 'FREE'
                      : itemPrice > 0
                          ? '$itemPrice \$WW Points'
                          : '$carbonPrice \$CC Points',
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
                      backgroundColor: context.theme.colorScheme.primary,
                      foregroundColor: context.theme.colorScheme.onPrimary,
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
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white),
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
      backgroundColor: context.theme.colorScheme.surface,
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
            Icon(
              LucideIcons.circleCheck,
              color: context.theme.colorScheme.primary,
              size: 96,
            ),
            const SizedBox(height: 32),
            Column(
              spacing: 8,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onGoToBackpack,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.theme.colorScheme.primary,
                      foregroundColor: context.theme.colorScheme.onPrimary,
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
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onUseNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.theme.colorScheme.primary,
                      foregroundColor: context.theme.colorScheme.onPrimary,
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

// dialogs
