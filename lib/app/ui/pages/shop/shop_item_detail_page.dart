/// ShopItemDetailPage displays the shop item detail UI as designed in Figma
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/ui/pages/shop/shop_item_detail_controller.dart';

export 'shop_item_detail_page.dart';

class ShopItemDetailPage extends GetView<ShopItemDetailController> {
  const ShopItemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F292B),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back,
        ),
        title: const Text(
          'Shops',
          style: TextStyle(
            color: Color(0xFF01DF71),
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.backpack_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon:
                const Icon(Icons.account_circle_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: const Column(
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
    return Obx(() {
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
                      Icons.inventory,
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
                  Icons.inventory,
                  color: Colors.white,
                  size: 80,
                ),
              ),
      );
    });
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
        children: [
          _ItemNameAndDescription(),
          SizedBox(height: 16),
          _ItemPrice(),
          SizedBox(height: 16),
          _ItemDateRange(),
          SizedBox(height: 16),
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
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.itemName,
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            controller.itemDescription,
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemPrice extends GetView<ShopItemDetailController> {
  const _ItemPrice();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: [
          const Icon(
            Icons.monetization_on,
            color: Color(0xFF01DF71),
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            '${controller.itemPrice} \$WW Coins',
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemDateRange extends GetView<ShopItemDetailController> {
  const _ItemDateRange();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: [
          const Icon(
            Icons.calendar_today,
            color: Color(0xFF01DF71),
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            controller.dateRange,
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemLocation extends GetView<ShopItemDetailController> {
  const _ItemLocation();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: [
          const Icon(
            Icons.location_on,
            color: Color(0xFF01DF71),
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            controller.shopName,
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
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
          Text(
            'Balance ${controller.userBalance.value} \$WW Coins',
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            'Cost ${controller.itemPrice} \$WW Coins',
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _RedeemButton extends GetView<ShopItemDetailController> {
  const _RedeemButton();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: controller.canRedeem && !controller.isRedeeming.value
              ? controller.showRedeemConfirmationDialog
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF01DF71),
            foregroundColor: const Color(0xFF010516),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: controller.isRedeeming.value
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Color(0xFF010516)),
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
