/// ShopItemDetailPage displays the shop item detail UI as designed in Figma
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/shop_item_detail_controller.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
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

    final currentBalance = item.carbonPrice > 0
        ? controller.userCarbonBalance.value
        : controller.userPointBalance.value.toDouble();
    final cost =
        item.carbonPrice > 0 ? item.carbonPrice : item.price.toDouble();
    final balanceAfter = currentBalance - cost;

    Get.dialog(
      _ConfirmPurchaseDialog(
        item: item,
        currentBalance: currentBalance,
        balanceAfterPurchase: balanceAfter,
        onConfirm: () {
          Get.back();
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
    Get.dialog(
      AlertDialog(
        title: const Text('Error'),
        content: Text('Failed to purchase item: $error'),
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
      _PurchaseSuccessDialog(
        item: item,
        onDone: () => Get.back<void>(),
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

// Dialogs

class _ConfirmPurchaseDialog extends StatelessWidget {
  const _ConfirmPurchaseDialog({
    required this.item,
    required this.currentBalance,
    required this.balanceAfterPurchase,
    required this.onConfirm,
    required this.onCancel,
  });

  final ShopItemModel item;
  final double currentBalance;
  final double balanceAfterPurchase;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  bool get isCarbonPrice => item.carbonPrice > 0;
  String get currencyLabel => isCarbonPrice ? 'WW' : 'WW';

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1F292B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Confirm Purchase',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: onCancel,
                  child: const Icon(
                    LucideIcons.x,
                    color: Colors.white54,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Item info
            Row(
              children: [
                // Item image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    item.imageUrl,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 70,
                        height: 70,
                        color: Colors.grey[800],
                        child: const Icon(
                          LucideIcons.image,
                          color: Colors.white54,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Item details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      // Category tag
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Food',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Price details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF151D1F),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildPriceRow(
                    'Price',
                    isCarbonPrice
                        ? item.carbonPrice.toInt()
                        : item.price,
                    isCarbonPrice ? 'CC' : 'WW',
                  ),
                  const Divider(color: Colors.white12, height: 24),
                  _buildPriceRow(
                    'Current Balance',
                    currentBalance.toInt(),
                    isCarbonPrice ? 'CC' : 'WW',
                  ),
                  const SizedBox(height: 12),
                  _buildPriceRow(
                    'Balance After\nPurchase',
                    balanceAfterPurchase.toInt(),
                    isCarbonPrice ? 'CC' : 'WW',
                    isHighlighted: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF01DF71),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Confirm Purchase',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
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

  Widget _buildPriceRow(
    String label,
    int value,
    String currency, {
    bool isHighlighted = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isHighlighted ? Colors.white : Colors.white70,
            fontSize: 13,
            fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: Color(0xFF01DF71),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: currency == 'WW'
                    ? const Text(
                        r'$',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : const Icon(
                        LucideIcons.leaf,
                        color: Colors.black,
                        size: 10,
                      ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '$value $currency',
              style: TextStyle(
                color: isHighlighted
                    ? const Color(0xFF01DF71)
                    : Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PurchaseSuccessDialog extends StatelessWidget {
  const _PurchaseSuccessDialog({
    required this.item,
    required this.onDone,
  });

  final ShopItemModel? item;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1F292B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      LucideIcons.check,
                      color: context.theme.colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Purchase Successful',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: onDone,
                  child: const Icon(
                    LucideIcons.x,
                    color: Colors.white54,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Success icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF01DF71),
                  width: 3,
                ),
              ),
              child: const Center(
                child: Icon(
                  LucideIcons.check,
                  color: Color(0xFF01DF71),
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Purchase Complete!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your item has been added successfully',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 24),
            // Item card
            if (item != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF151D1F),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item!.imageUrl,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 50,
                            height: 50,
                            color: Colors.grey[800],
                            child: const Icon(
                              LucideIcons.image,
                              color: Colors.white54,
                              size: 20,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item!.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                width: 16,
                                height: 16,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF01DF71),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: item!.carbonPrice > 0
                                      ? const Icon(
                                          LucideIcons.leaf,
                                          color: Colors.black,
                                          size: 9,
                                        )
                                      : const Text(
                                          r'$',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                item!.carbonPrice > 0
                                    ? '${item!.carbonPrice.toInt()} CC'
                                    : '${item!.price} WW',
                                style: const TextStyle(
                                  color: Color(0xFF01DF71),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            // Done button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onDone,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF01DF71),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
