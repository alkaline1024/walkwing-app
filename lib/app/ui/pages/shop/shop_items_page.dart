/// ShopItemsPage displays the shop items UI as designed in Figma
library;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/shop_items_controller.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/data/services/external_link_service.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/app/utils/social_media_utils.dart';
import 'package:walkwing/l10n/l10n.dart';

class ShopItemsPage extends GetView<ShopItemsController> {
  const ShopItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.shop,
      child: const Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _ShopHeader(),
                ),
                SliverSafeArea(
                  top: false,
                  bottom: false,
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _BalanceDisplay(),
                        SizedBox(height: 12),
                        _ShopDescription(),
                        _ContactShopSection(),
                        SizedBox(height: 16),
                        _DownloadCatalogButton(),
                        SizedBox(height: 16),
                        _ShopSearchBar(),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  sliver: _ShopItemsSliverGrid(),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],
            ),
          ),
          BottomNavBar(currentIndex: 4),
        ],
      ),
    );
  }
}

class _ShopHeader extends GetView<ShopItemsController> {
  const _ShopHeader();

  @override
  Widget build(BuildContext context) {
    final shop = controller.shop;
    final imageUrl =
        shop != null ? ApiUrlHelper.getShopImageUrl(shop.id) : null;

    return Stack(
      children: [
        // Shop Image
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[800],
          ),
          child: imageUrl != null
              ? Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[800],
                      child: const Icon(
                        LucideIcons.store,
                        color: Colors.white54,
                        size: 60,
                      ),
                    );
                  },
                )
              : const Icon(
                  LucideIcons.store,
                  color: Colors.white54,
                  size: 60,
                ),
        ),
        // Gradient overlay
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.7),
              ],
            ),
          ),
        ),
        // Shop info overlay
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.shopName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              if (shop != null) _buildLocationRow(shop),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationRow(ShopModel shop) {
    final location = shop.apiModel.location;
    var address = '';
    if (location is Location) {
      address = (location.address as String?) ?? '';
    }
    if (address.isEmpty) return const SizedBox.shrink();

    return Row(
      children: [
        const Icon(
          LucideIcons.mapPin,
          color: Colors.white70,
          size: 14,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            address,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _BalanceDisplay extends GetView<ShopItemsController> {
  const _BalanceDisplay();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF101828),
        border: Border.all(
          color: const Color(0xFF1e2939),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // WW Coins
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/ww_coin.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.wwCoins,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    Obx(
                      () => Text(
                        formatWalkWingPoint(controller.userBalance.value),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // CC Coins
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFA500),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      LucideIcons.leaf,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.ccCoins,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    Obx(
                      () => Text(
                        controller.userCarbonBalance.value.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShopDescription extends GetView<ShopItemsController> {
  const _ShopDescription();

  @override
  Widget build(BuildContext context) {
    final description = controller.shopDescription;
    if (description.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        description,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 13,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ContactShopSection extends GetView<ShopItemsController> {
  const _ContactShopSection();

  @override
  Widget build(BuildContext context) {
    final socialMedias = controller.shop?.socialMedias ?? <SocialMedia>[];
    if (socialMedias.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '${l10n.contact} ${l10n.shop}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final media in socialMedias)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: _ContactIconButton(media: media),
              ),
          ],
        ),
      ],
    );
  }
}

class _ContactIconButton extends StatelessWidget {
  const _ContactIconButton({required this.media});

  final SocialMedia media;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => ExternalLinkService().openSocialMediaApp(media),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xFF01DF71),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: FaIcon(
                faIconForType(media.type),
                size: 22,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            media.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _DownloadCatalogButton extends GetView<ShopItemsController> {
  const _DownloadCatalogButton();

  @override
  Widget build(BuildContext context) {
    final hasCatalog = controller.shop?.apiModel.hasShopItemCatalog ?? false;
    final l10n = context.l10n;

    final iconColor = hasCatalog ? const Color(0xFF01DF71) : Colors.white38;
    final textColor = hasCatalog ? Colors.white : Colors.white38;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: hasCatalog ? controller.navigateToItemCatalogsPage : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF101828),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.fileText, size: 18, color: iconColor),
              const SizedBox(width: 8),
              Text(l10n.downloadCatalog),
              const SizedBox(width: 8),
              Icon(LucideIcons.download, size: 18, color: iconColor),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShopSearchBar extends GetView<ShopItemsController> {
  const _ShopSearchBar();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        onChanged: (value) => controller.selectedCategoryIndex = value,
        decoration: InputDecoration(
          hintText: l10n.whatAreYouLookingFor,
          hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),
          prefixIcon: const Icon(LucideIcons.search, color: Colors.white54),
          filled: true,
          fillColor: const Color(0xFF1F292B),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF01DF71)),
          ),
        ),
      ),
    );
  }
}

class _ShopItemsSliverGrid extends GetView<ShopItemsController> {
  const _ShopItemsSliverGrid();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const SliverFillRemaining(
          hasScrollBody: false,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.error.value.isNotEmpty) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${controller.error.value}',
                  style: const TextStyle(color: Colors.red),
                ),
                ElevatedButton(
                  onPressed: () => controller.loadShopItems(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
      }

      if (controller.filteredItems.isEmpty) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Text(
              context.l10n.noItemsAvailable,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        );
      }

      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.65,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final item = controller.filteredItems[index];
            return _ShopItemCard(item: item);
          },
          childCount: controller.filteredItems.length,
        ),
      );
    });
  }
}

class _ShopItemCard extends StatelessWidget {
  const _ShopItemCard({required this.item});
  final ShopItemModel item;

  void _showPurchaseDialog() {
    final controller = Get.find<ShopItemsController>();
    final isCarbonPrice = item.carbonPrice > 0;
    final currentBalance = controller.userBalance.value;
    final currentCarbonBalance = controller.userCarbonBalance.value;
    final cost = item.price.toDouble();
    final costCarbon = item.carbonPrice;
    final balanceCarbonAfter = currentCarbonBalance - costCarbon;
    final balanceAfter = currentBalance - cost;
    final canAfford = balanceAfter >= 0;

    Get.dialog(
      _ConfirmPurchaseDialog(
        item: item,
        currentBalance: currentBalance,
        currentCarbonBalance: currentCarbonBalance,
        balanceAfterPurchase: balanceAfter,
        balanceCarbonAfterPurchase: balanceCarbonAfter,
        canAfford: canAfford,
        onConfirm: () {
          controller.purchaseItem(item).then((result) {
            switch (result) {
              case Ok():
                _showSuccessDialog();
              case Error():
                _showErrorDialog(extractErrorDetail(result.error));
            }
          });
        },
      ),
    );
  }

  void _showSuccessDialog() {
    Get.dialog(
      _PurchaseSuccessDialog(
        item: item,
      ),
      barrierDismissible: false,
    );
  }

  void _showErrorDialog(String error) {
    final l10n = Get.context!.l10n;
    Get.dialog(
      Builder(
        builder: (context) => AlertDialog(
          title: Text(l10n.error),
          content: Text(l10n.failedToPurchaseItem(error)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F292B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Circular image
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: _buildImageWidget(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Item name
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              item.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.description,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(height: 2),
          // Stock
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                context.l10n.stockCount(item.stockAmount),
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          // Price
          _buildPriceRow(context),
          // Buy button
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
            child: SizedBox(
              width: double.infinity,
              height: 36,
              child: ElevatedButton(
                onPressed: _showPurchaseDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF01DF71),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 0,
                ),
                child: Text(
                  context.l10n.buy,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildPriceRow(BuildContext context) {
    final hasWW = item.price > 0;
    final hasCC = item.carbonPrice > 0;

    if (!hasWW && !hasCC) {
      return Text(
        context.l10n.free,
        style: const TextStyle(
          color: Color(0xFF01DF71),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (hasWW) ...[
          Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/ww_coin.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${item.price} WW',
            style: const TextStyle(
              color: Color(0xFF01DF71),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        if (hasWW && hasCC) const SizedBox(width: 8),
        if (hasCC) ...[
          Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Color(0xFFFFA500),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                LucideIcons.leaf,
                color: Colors.black,
                size: 10,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${item.carbonPrice.toStringAsFixed(1)} CC',
            style: const TextStyle(
              color: Color(0xFFFFA500),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildImageWidget() {
    return Image.network(
      item.imageUrl,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[800],
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 2,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[800],
          child: const Icon(
            LucideIcons.image,
            color: Colors.white54,
            size: 40,
          ),
        );
      },
    );
  }
}

// Purchase Dialogs

class _ConfirmPurchaseDialog extends StatelessWidget {
  const _ConfirmPurchaseDialog({
    required this.item,
    required this.currentBalance,
    required this.currentCarbonBalance,
    required this.balanceAfterPurchase,
    required this.balanceCarbonAfterPurchase,
    required this.canAfford,
    required this.onConfirm,
  });

  final ShopItemModel item;
  final int currentBalance;
  final double currentCarbonBalance;
  final double balanceAfterPurchase;
  final double balanceCarbonAfterPurchase;
  final bool canAfford;
  final VoidCallback onConfirm;

  bool get isCarbonPrice => item.carbonPrice > 0;
  bool get isWWPrice => item.price > 0;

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
                Text(
                  context.l10n.confirmPurchase,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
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
                    context.l10n.wwPrice,
                    item.price.toString(),
                    'WW',
                  ),
                  const SizedBox(height: 12),
                  _buildPriceRow(
                    context.l10n.ccPrice,
                    item.carbonPrice.toStringAsFixed(1),
                    'CC',
                  ),
                  const Divider(color: Colors.white12, height: 24),
                  _buildPriceRow(
                    context.l10n.currentBalance,
                    currentBalance.toString(),
                    'WW',
                  ),
                  const SizedBox(height: 12),
                  _buildPriceRow(
                    context.l10n.currentBalance,
                    currentCarbonBalance.toStringAsFixed(1),
                    'CC',
                  ),
                  const Divider(color: Colors.white12, height: 12),
                  _buildPriceRow(
                    context.l10n.balanceAfterPurchase,
                    balanceAfterPurchase.toString(),
                    'WW',
                    isHighlighted: true,
                  ),
                  _buildPriceRow(
                    context.l10n.balanceAfterPurchase,
                    balanceCarbonAfterPurchase.toStringAsFixed(1),
                    'CC',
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
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      context.l10n.cancel,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: canAfford
                        ? () {
                            Navigator.of(context).pop();
                            onConfirm();
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF01DF71),
                      foregroundColor: Colors.black,
                      disabledBackgroundColor: Colors.grey[700],
                      disabledForegroundColor: Colors.grey[400],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                    ),
                    child: Text(
                      context.l10n.confirm,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (!canAfford) ...[
              const SizedBox(height: 12),
              Text(
                context.l10n.insufficientBalance,
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(
    String label,
    String value,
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
              decoration: currency == 'WW'
                  ? const BoxDecoration(
                      shape: BoxShape.circle,
                    )
                  : const BoxDecoration(
                      color: Color(0xFFFFA500),
                      shape: BoxShape.circle,
                    ),
              child: Center(
                child: currency == 'WW'
                    ? Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/ww_coin.png',
                            fit: BoxFit.cover,
                          ),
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
                color: isHighlighted ? const Color(0xFF01DF71) : Colors.white,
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
  });

  final ShopItemModel item;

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
                    Text(
                      context.l10n.purchaseSuccessful,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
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
            Text(
              context.l10n.purchaseComplete,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.itemAddedSuccessfully,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 24),
            // Item card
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
                      item.imageUrl,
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
                          item.name,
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
                                child: item.carbonPrice > 0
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
                              '${item.price} WW / ${item.carbonPrice.toStringAsFixed(1)} CC',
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
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF01DF71),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                child: Text(
                  context.l10n.done,
                  style: const TextStyle(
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
