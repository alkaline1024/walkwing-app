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
    return const Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _ShopHeader(),
                ),
                SliverToBoxAdapter(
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
    final topPadding = MediaQuery.of(context).padding.top;
    final imageHeight = 250.0 + topPadding;
    debugPrint('shop location: ${shop?.apiModel.location}');
    return Stack(
      children: [
        // Shop Image
        Container(
          width: double.infinity,
          height: imageHeight,
          decoration: BoxDecoration(
            color: context.theme.colorScheme.surfaceContainer,
          ),
          child: imageUrl != null
              ? Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: context.theme.colorScheme.surfaceContainer,
                      child: Icon(
                        LucideIcons.store,
                        color: context.theme.colorScheme.onSurfaceVariant,
                        size: 60,
                      ),
                    );
                  },
                )
              : Icon(
                  LucideIcons.store,
                  color: context.theme.colorScheme.onSurfaceVariant,
                  size: 60,
                ),
        ),
        // Gradient overlay
        Container(
          width: double.infinity,
          height: imageHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                context.theme.colorScheme.surface.withValues(alpha: 0.7),
              ],
            ),
          ),
        ),
        // Back button
        Positioned(
          top: topPadding + 8,
          left: 16,
          child: GestureDetector(
            onTap: () => Get.back<void>(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.chevronLeft,
                color: Colors.white,
                size: 24,
              ),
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
                style: TextStyle(
                  color: context.theme.colorScheme.onSurface,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              if (shop != null) _buildLocationRow(context, shop),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationRow(BuildContext context, ShopModel shop) {
    final location = shop.apiModel.location;
    var address = '';
    final locale = Get.locale?.languageCode ?? 'en';

    dynamic addr;
    if (location is Location) {
      addr = location.address;
    } else if (location is Map) {
      addr = location['address'];
    }

    if (addr is String) {
      address = addr;
    } else if (addr is Map) {
      address = addr[locale]?.toString() ??
          addr['en']?.toString() ??
          addr.values.first?.toString() ??
          '';
    }

    if (address.isEmpty) return const SizedBox.shrink();

    return Row(
      children: [
        Icon(
          LucideIcons.mapPin,
          color: context.theme.colorScheme.onSurfaceVariant,
          size: 14,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            address,
            style: TextStyle(
              color: context.theme.colorScheme.onSurfaceVariant,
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
                      style: TextStyle(
                        color: context.theme.colorScheme.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                    Obx(
                      () => Text(
                        formatWalkWingPoint(controller.userBalance.value),
                        style: TextStyle(
                          color: context.theme.colorScheme.onSurface,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color:
                        context.theme.colorScheme.surfaceTint.withOpacity(0.4),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      LucideIcons.leaf,
                      color: context.theme.colorScheme.surfaceTint,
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
                      style: TextStyle(
                        color: context.theme.colorScheme.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                    Obx(
                      () => Text(
                        controller.userCarbonBalance.value.toStringAsFixed(1),
                        style: TextStyle(
                          color: context.theme.colorScheme.onSurface,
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
        style: TextStyle(
          color: context.theme.colorScheme.onSurfaceVariant,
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
      children: [
        Text(
          '${l10n.contact} ${l10n.shop}',
          style: TextStyle(
            color: context.theme.colorScheme.onSurface,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        if (socialMedias.length <= 3)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final media in socialMedias)
                _ContactIconButton(media: media),
            ],
          )
        else
          SizedBox(
            height: 94,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: socialMedias.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return _ContactIconButton(media: socialMedias[index]);
              },
            ),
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
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: context.theme.colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: FaIcon(
                faIconForType(media.type),
                size: 22,
                color: context.theme.colorScheme.onPrimary,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            media.name,
            style: TextStyle(
              color: context.theme.colorScheme.onSurface,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          ],
        ),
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
          hintStyle: TextStyle(
              color: context.theme.colorScheme.onSurfaceVariant, fontSize: 14),
          prefixIcon: Icon(LucideIcons.search,
              color: context.theme.colorScheme.onSurfaceVariant),
          filled: true,
          fillColor: context.theme.colorScheme.surfaceContainer,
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
            borderSide: BorderSide(color: context.theme.colorScheme.primary),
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
                  style: TextStyle(color: context.theme.colorScheme.error),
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
              style: TextStyle(color: context.theme.colorScheme.onSurface),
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
        color: context.theme.colorScheme.surfaceContainer,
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
              style: TextStyle(
                color: context.theme.colorScheme.onSurface,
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
                style: TextStyle(
                  color: context.theme.colorScheme.onSurfaceVariant,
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
                style: TextStyle(
                  color: context.theme.colorScheme.onSurfaceVariant,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          // Price
          _buildPriceRow(context),
          // Buy button
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
            child: SizedBox(
              width: double.infinity,
              height: 36,
              child: ElevatedButton(
                onPressed: _showPurchaseDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.theme.colorScheme.primary,
                  foregroundColor: context.theme.colorScheme.onPrimary,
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
        style: TextStyle(
          color: context.theme.colorScheme.primary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Row(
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
              style: TextStyle(
                color: context.theme.colorScheme.primary,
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
              decoration: BoxDecoration(
                color: context.theme.colorScheme.surfaceTint.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  LucideIcons.leaf,
                  color: context.theme.colorScheme.surfaceTint,
                  size: 10,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              '${item.carbonPrice.toStringAsFixed(1)} CC',
              style: TextStyle(
                color: context.theme.colorScheme.surfaceTint,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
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
          color: Theme.of(context).colorScheme.surfaceContainer,
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.onSurface,
              ),
              strokeWidth: 2,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          color: Theme.of(context).colorScheme.surfaceContainer,
          child: Icon(
            LucideIcons.image,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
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
      backgroundColor: context.theme.colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.confirmPurchase,
                  style: TextStyle(
                    color: context.theme.colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(
                    LucideIcons.x,
                    color: context.theme.colorScheme.onSurfaceVariant,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Item info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF233147),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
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
                          color:
                              context.theme.colorScheme.surfaceContainerHighest,
                          child: Icon(
                            LucideIcons.image,
                            color: context.theme.colorScheme.onSurfaceVariant,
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
                          style: TextStyle(
                            color: context.theme.colorScheme.onSurface,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: TextStyle(
                            color: context.theme.colorScheme.onSurfaceVariant,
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
                            color: context.theme.colorScheme.onSurface
                                .withValues(alpha: .12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Food',
                            style: TextStyle(
                              color: context.theme.colorScheme.onSurfaceVariant,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Price details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF233147),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildPriceRow(
                    context,
                    context.l10n.wwPrice,
                    item.price.toString(),
                    'WW',
                  ),
                  const SizedBox(height: 12),
                  _buildPriceRow(
                    context,
                    context.l10n.ccPrice,
                    item.carbonPrice.toStringAsFixed(1),
                    'CC',
                  ),
                  Divider(
                    color: context.theme.colorScheme.onSurface
                        .withValues(alpha: .12),
                    height: 24,
                  ),
                  _buildPriceRow(
                    context,
                    context.l10n.currentBalance,
                    currentBalance.toString(),
                    'WW',
                  ),
                  const SizedBox(height: 12),
                  _buildPriceRow(
                    context,
                    context.l10n.currentBalance,
                    currentCarbonBalance.toStringAsFixed(1),
                    'CC',
                  ),
                  Divider(
                    color: context.theme.colorScheme.onSurface
                        .withValues(alpha: .12),
                    height: 12,
                  ),
                  _buildPriceRow(
                    context,
                    context.l10n.balanceAfterPurchase,
                    balanceAfterPurchase.toString(),
                    'WW',
                    isHighlighted: true,
                  ),
                  _buildPriceRow(
                    context,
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
                      foregroundColor: context.theme.colorScheme.onSurface,
                      side: BorderSide(
                        color: context.theme.colorScheme.onSurface
                            .withValues(alpha: .24),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      minimumSize: const Size(0, 48),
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
                      backgroundColor: context.theme.colorScheme.primary,
                      foregroundColor: context.theme.colorScheme.onPrimary,
                      disabledBackgroundColor:
                          context.theme.colorScheme.surfaceContainerHighest,
                      disabledForegroundColor:
                          context.theme.colorScheme.onSurfaceVariant,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      minimumSize: const Size(0, 48),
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
                style: TextStyle(
                  color: context.theme.colorScheme.error,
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
    BuildContext context,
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
            color: isHighlighted
                ? context.theme.colorScheme.onSurface
                : context.theme.colorScheme.onSurfaceVariant,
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
                  : BoxDecoration(
                      color: context.theme.colorScheme.surfaceTint
                          .withOpacity(0.4),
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
                    : Icon(
                        LucideIcons.leaf,
                        color: context.theme.colorScheme.surfaceTint,
                        size: 10,
                      ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '$value $currency',
              style: TextStyle(
                color: isHighlighted
                    ? context.theme.colorScheme.primary
                    : context.theme.colorScheme.onSurface,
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
      backgroundColor: context.theme.colorScheme.surfaceContainer,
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
                      style: TextStyle(
                        color: context.theme.colorScheme.onSurface,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(
                    LucideIcons.x,
                    color: context.theme.colorScheme.onSurfaceVariant,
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
                  color: context.theme.colorScheme.primary,
                  width: 3,
                ),
              ),
              child: Center(
                child: Icon(
                  LucideIcons.check,
                  color: context.theme.colorScheme.primary,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              context.l10n.purchaseComplete,
              style: TextStyle(
                color: context.theme.colorScheme.onSurface,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.itemAddedSuccessfully,
              style: TextStyle(
                color: context.theme.colorScheme.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 24),
            // Item card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: context.theme.colorScheme.surfaceContainerLowest,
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
                          color:
                              context.theme.colorScheme.surfaceContainerHighest,
                          child: Icon(
                            LucideIcons.image,
                            color: context.theme.colorScheme.onSurfaceVariant,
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
                          style: TextStyle(
                            color: context.theme.colorScheme.onSurface,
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
                              decoration: BoxDecoration(
                                color: item.carbonPrice > 0
                                    ? context.theme.colorScheme.surfaceTint
                                        .withOpacity(0.4)
                                    : context.theme.colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: item.carbonPrice > 0
                                    ? Icon(
                                        LucideIcons.leaf,
                                        color: context
                                            .theme.colorScheme.surfaceTint,
                                        size: 9,
                                      )
                                    : Text(
                                        r'$',
                                        style: TextStyle(
                                          color: context
                                              .theme.colorScheme.onPrimary,
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${item.price} WW / ${item.carbonPrice.toStringAsFixed(1)} CC',
                              style: TextStyle(
                                color: item.carbonPrice > 0
                                    ? context.theme.colorScheme.surfaceTint
                                    : context.theme.colorScheme.primary,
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
                  backgroundColor: context.theme.colorScheme.primary,
                  foregroundColor: context.theme.colorScheme.onPrimary,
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
