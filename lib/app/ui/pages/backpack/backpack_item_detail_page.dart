import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';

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
                        _buildItemImage(item),

                        // Item Details
                        _buildItemDetails(item),

                        // Add some bottom padding
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Redeem Bar (fixed at bottom)
                _buildRedeemBar(item),
              ],
            ),
    );
  }

  Widget _buildItemImage(BackpackItemModel item) {
    return Container(
      height: 329.5,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        color: Color(0xFFF7F9FB),
      ),
      child: item.imageUrl != null && item.imageUrl!.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildImagePlaceholder();
                },
              ),
            )
          : _buildImagePlaceholder(),
    );
  }

  Widget _buildImagePlaceholder() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            color: Color(0xFF1F292B),
            size: 48, // Reduced size
          ),
          SizedBox(height: 8), // Reduced spacing
          Text(
            'No Image Available',
            style: TextStyle(
              color: Color(0xFF1F292B),
              fontSize: 14, // Reduced font size
              fontFamily: 'Roboto Condensed',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemDetails(BackpackItemModel item) {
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
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18, // Reduced font size
                  fontFamily: 'Roboto Condensed',
                ),
              ),
              const SizedBox(height: 6), // Reduced spacing
              Text(
                item.itemDescription,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13, // Reduced font size
                  fontFamily: 'Roboto Condensed',
                ),
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Purchase date
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                color: Color(0xFF01DF71),
                size: 18, // Reduced size
              ),
              const SizedBox(width: 6), // Reduced spacing
              Text(
                _formatDate(item.purchaseDate),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14, // Reduced font size
                  fontFamily: 'Roboto Condensed',
                ),
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Shop name
          Row(
            children: [
              const Icon(
                Icons.location_on,
                color: Color(0xFF01DF71),
                size: 18, // Reduced size
              ),
              const SizedBox(width: 6), // Reduced spacing
              Text(
                item.shopName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14, // Reduced font size
                  fontFamily: 'Roboto Condensed',
                ),
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Price information
          Container(
            padding: const EdgeInsets.all(12), // Reduced padding
            decoration: BoxDecoration(
              color: const Color(0xFF1F292B),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Price Information',
                  style: TextStyle(
                    color: Color(0xFF01DF71),
                    fontSize: 14, // Reduced font size
                    fontFamily: 'Roboto Condensed',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6), // Reduced spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Price:',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
                      ),
                    ),
                    Text(
                      '${item.price} WW Points',
                      style: const TextStyle(
                        color: Color(0xFF01DF71),
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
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
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
                      ),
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
                const Text(
                  'Status Information',
                  style: TextStyle(
                    color: Color(0xFF01DF71),
                    fontSize: 14, // Reduced font size
                    fontFamily: 'Roboto Condensed',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6), // Reduced spacing
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Redeem Method:',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
                      ),
                    ),
                    Text(
                      item.redeemMethod,
                      style: const TextStyle(
                        color: Color(0xFF01DF71),
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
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
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
                      ),
                    ),
                    Text(
                      item.shippingStatus,
                      style: const TextStyle(
                        color: Color(0xFF01DF71),
                        fontSize: 13, // Reduced font size
                        fontFamily: 'Roboto Condensed',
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
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13, // Reduced font size
                          fontFamily: 'Roboto Condensed',
                        ),
                      ),
                      Text(
                        item.redeemedDate != null
                            ? _formatDate(item.redeemedDate!)
                            : 'Yes',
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRedeemBar(BackpackItemModel item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF1F292B),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                  backgroundColor: const Color(0xFF01DF71),
                  foregroundColor: const Color(0xFF010516),
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                  ), // Reduced padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Enter Address to Ship',
                  style: TextStyle(
                    fontSize: 16, // Reduced font size
                    fontFamily: 'Roboto Condensed',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ] else ...[
            const Text(
              'Item has been redeemed successfully!',
              style: TextStyle(
                color: Color(0xFF01DF71),
                fontSize: 14, // Reduced font size
                fontFamily: 'Roboto Condensed',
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
    return '${date.day} ${_getMonthName(date.month)} ${date.year}';
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }
}
