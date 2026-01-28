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
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';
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
                SliverSafeArea(
                  minimum: EdgeInsets.symmetric(horizontal: 16),
                  bottom: false,
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ShopSearchBar(),
                        _BalanceDisplay(),
                        _ShopNameDisplay(),
                        _ShopDescription(),
                        _ShopSocialMediaSection(),
                        _ItemCatalogsButton(),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  sliver: _ShopItemsSliverGrid(),
                ),
                // Add bottom padding for better scroll experience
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

class _ShopSearchBar extends GetView<ShopItemsController> {
  const _ShopSearchBar();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: TextField(
        onChanged: (value) => controller.selectedCategoryIndex = value,
        decoration: InputDecoration(
          hintText: l10n.whatAreYouLookingFor,
          hintStyle: const TextStyle(color: Color(0xFFF7F9FB), fontSize: 14),
          prefixIcon: const Icon(LucideIcons.search, color: Colors.white),
          filled: true,
          fillColor: const Color(0xFF1F292B),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFF7F9FB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFF7F9FB)),
          ),
        ),
      ),
    );
  }
}

class _BalanceDisplay extends GetView<ShopItemsController> {
  const _BalanceDisplay();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          LucideIcons.wallet,
          color: Colors.white,
          size: 24,
        ),
        const SizedBox(width: 8),
        Obx(
          () => Text(
            'Balance ${formatWalkWingPoint(controller.userBalance.value)} ${l10n.wwPoints}',
            style: const TextStyle(
              color: Color(0xFFF7F9FB),
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _ShopNameDisplay extends GetView<ShopItemsController> {
  const _ShopNameDisplay();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        controller.shopName,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.center,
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
      padding: const EdgeInsets.only(bottom: 8),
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

class _ShopSocialMediaSection extends GetView<ShopItemsController> {
  const _ShopSocialMediaSection();

  @override
  Widget build(BuildContext context) {
    final socialMedias = controller.shop?.socialMedias ?? <SocialMedia>[];
    if (socialMedias.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            l10n.socialMedia,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final media in socialMedias)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _SocialMediaChip(media: media),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SocialMediaChip extends StatelessWidget {
  const _SocialMediaChip({required this.media});

  final SocialMedia media;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => ExternalLinkService().openSocialMediaApp(media),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 220),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1F292B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FaIcon(
                  faIconForType(media.type),
                  size: 18,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    media.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Text(
              media.url,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemCatalogsButton extends GetView<ShopItemsController> {
  const _ItemCatalogsButton();

  @override
  Widget build(BuildContext context) {
    if (!(controller.shop?.apiModel.hasShopItemCatalog ?? false)) {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: () {
          controller.navigateToItemCatalogsPage();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF01DF71),
          foregroundColor: const Color(0xFF010516),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 4,
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Item Catalogs',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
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
        return const SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Text(
              'No items available',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      }

      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.75,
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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.find<ShopItemsController>().navigateToItemDetail(item);
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: context.theme.colorScheme.surface,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
              child: _buildImageWidget(),
            ),
            const SizedBox(height: 8), // Reduced from 10
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ), // Reduced padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4), // Reduced from 8
                  if (item.price > 0)
                    Text(
                      '${item.price} \$WW Points',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  if (item.carbonPrice > 0)
                    Text(
                      '${item.carbonPrice} \$CC Points',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  if (item.price == 0 && item.carbonPrice == 0)
                    const Text(
                      'FREE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.green,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget() {
    return Image.network(
      item.imageUrl,
      width: double.infinity,
      height: 120, // Reduced from 188 to prevent overflow
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: double.infinity,
          height: 160,
          color: Colors.grey[800],
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: 160, // Reduced from 188 to prevent overflow
          color: Colors.grey[800],
          child: const Icon(
            LucideIcons.archive,
            color: Colors.white,
            size: 30, // Reduced icon size
          ),
        );
      },
    );
  }
}
