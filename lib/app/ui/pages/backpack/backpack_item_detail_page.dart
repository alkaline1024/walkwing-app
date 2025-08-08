import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/utils/date_utils.dart';

class BackpackItemDetailPage extends GetView<BackpackController> {
  const BackpackItemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final item = Get.arguments as BackpackItemModel?;

    return MainLayout(
      title: 'Item Detail',
      child: item == null
          ? const Center(
              child: Text(
                'Item not found',
                style: TextStyle(color: Colors.white),
              ),
            )
          : Column(
              children: [
                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Item Image
                        _buildItemImage(context, item),

                        // Item Details
                        _buildItemDetails(context, item),

                        // Add some bottom padding
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Redeem Bar (fixed at bottom)
                _buildRedeemBar(context, item),
              ],
            ),
    );
  }

  Widget _buildItemImage(BuildContext context, BackpackItemModel item) {
    return Container(
      height: 329.5,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: item.imageUrl != null && item.imageUrl!.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildImagePlaceholder(context);
                },
              ),
            )
          : _buildImagePlaceholder(context),
    );
  }

  Widget _buildImagePlaceholder(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.inventory_2_outlined,
            color: Colors.black,
            size: 48, // Reduced size
          ),
          const SizedBox(height: 8), // Reduced spacing
          Text(
            'No Image Available',
            style: context.theme.textTheme.bodyMedium?.copyWith(
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemDetails(BuildContext context, BackpackItemModel item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Item name and description
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.itemName,
                style: context.theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 6), // Reduced spacing
              Text(
                item.itemDescription,
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Purchase date
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6), // Reduced spacing
              Text(
                _formatDate(item.purchaseDate),
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Shop name
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6), // Reduced spacing
              Text(
                item.shopName,
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Price information
          Container(
            padding: const EdgeInsets.all(12), // Reduced padding
            decoration: BoxDecoration(
              color: context.theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Price Information',
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6), // Reduced spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Price:',
                    ),
                    Text(
                      '${item.price} WW Points',
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: context.theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3), // Reduced spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Carbon Price:',
                    ),
                    Text(
                      '${item.carbonPrice} kg CO2',
                      style: const TextStyle(
                        color: Color(0xFF01DF71),
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Status information
          Container(
            padding: const EdgeInsets.all(12), // Reduced padding
            decoration: BoxDecoration(
              color: const Color(0xFF1F292B),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Status Information',
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6), // Reduced spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Redeem Method:',
                    ),
                    Text(
                      item.redeemMethod,
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: context.theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3), // Reduced spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Shipping Status:',
                    ),
                    Text(
                      item.shippingStatus,
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: context.theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (item.isRedeemed) ...[
                  const SizedBox(height: 3), // Reduced spacing
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Redeemed:',
                      ),
                      Text(
                        item.redeemedDate != null
                            ? _formatDate(item.redeemedDate!)
                            : 'Yes',
                        style: context.theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRedeemBar(BuildContext context, BackpackItemModel item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Prevent unnecessary expansion
        children: [
          if (!item.isRedeemed) ...[
            const Text(
              'To ship this reward, please first provide your shipping address',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13, // Reduced font size
                fontFamily: 'Roboto Condensed',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12), // Reduced spacing
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO(dev): Implement shipping address input
                  Get.snackbar(
                    'Coming Soon',
                    'Shipping address feature will be implemented soon!',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.theme.colorScheme.primary,
                  foregroundColor: context.theme.colorScheme.surface,
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                  ), // Reduced padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Enter Address to Ship',
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ] else ...[
            Text(
              'Item has been redeemed successfully!',
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: context.theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormatter.formatLocalizedDate(date);
  }
}
