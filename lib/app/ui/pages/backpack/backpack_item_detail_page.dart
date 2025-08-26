import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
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
      child: item.imageUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.imageUrl,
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
                item.shopNameDisplay,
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
          if (!item.isRedeemed &&
              !item.isRedeemable &&
              !controller.isUserAddressFilled())
            ..._buildWidgetsEnterAddressToShip(context, item)
          else if (!item.isRedeemed &&
              !item.isRedeemable &&
              controller.isUserAddressFilled())
            ..._buildWidgetsRequestToShipReward(context, item)
          else if (!item.isRedeemed && item.isRedeemable)
            ..._buildWidgetsSelfOrStaffRedeemBar(context, item)
          else ...[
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

  // Build the widgets for entering the shipping address incase of user didn't save or enter their address yet
  List<Widget> _buildWidgetsEnterAddressToShip(
      BuildContext context, BackpackItemModel item) {
    return [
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
          onPressed: () async {
            final result = await Get.toNamed('/profile/edit-address');
            if (result != null && result != false) {
              Get
                ..back()
                // ignore: unawaited_futures
                ..toNamed(
                  AppRoutes.BACKPACK_ITEM_DETAIL,
                  arguments: item,
                );
            }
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
    ];
  }

  // Build the widgets for requesting to ship the reward
  List<Widget> _buildWidgetsRequestToShipReward(
      BuildContext context, BackpackItemModel item) {
    return [
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            _showRequestToShipRewardDialog(item);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: context.theme.colorScheme.primary,
            foregroundColor: context.theme.colorScheme.surface,
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            'Request to ship reward',
            style: context.theme.textTheme.bodyMedium?.copyWith(
              color: context.theme.colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    ];
  }

  // Build the widgets for self-redeeming the item
  List<Widget> _buildWidgetsSelfOrStaffRedeemBar(
    BuildContext context,
    BackpackItemModel item,
  ) {
    return [
      RichText(
          text: TextSpan(
        text: 'Redeem Method ',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontFamily: 'Roboto Condensed',
        ),
        children: [
          TextSpan(
            text: 'Self Redeem',
            style: TextStyle(
              color: context.theme.colorScheme.primary,
              fontSize: 13,
              fontFamily: 'Roboto Condensed',
            ),
          ),
        ],
      )),
      const SizedBox(height: 12),
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            if (item.isRedeemByYourself) {
              _showSelfRedeemConfirmationDialog(item);
            } else {
              _showStaffRedeemConfirmationDialog(item);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: context.theme.colorScheme.primary,
            foregroundColor: context.theme.colorScheme.surface,
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            'Redeem',
            style: context.theme.textTheme.bodyMedium?.copyWith(
              color: context.theme.colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    ];
  }

  void _showRequestToShipRewardDialog(BackpackItemModel item) {
    Get.dialog(
      _RequestToShipRewardDialog(
        itemName: item.itemName.getLocalizedName(),
        onConfirm: () {
          // TODO(dev): Implement request to ship reward
          Get
            ..back() // Close dialog
            ..snackbar(
              'Coming Soon',
              'Shipping address feature will be implemented soon!',
              snackPosition: SnackPosition.BOTTOM,
            );
        },
        onCancel: () async => Get.back(),
      ),
    );
  }

  void _showSelfRedeemConfirmationDialog(BackpackItemModel item) {
    Get.dialog(
      _SelfRedeemConfirmationDialog(
        itemName: item.itemName.getLocalizedName(),
        onConfirm: () {
          Get.back(); // Close dialog
          controller.redeemItem(item.id);
        },
        onCancel: () async => Get.back(),
      ),
    );
  }

  void _showStaffRedeemConfirmationDialog(BackpackItemModel item) {
    Get.dialog(
      _StaffRedeemConfirmationDialog(
        item: item,
        onLocationTap: () => Get.back,
        onCancel: () async => Get.back(),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormatter.formatLocalizedDate(date);
  }
}

// dialogs

class _RequestToShipRewardDialog extends StatelessWidget {
  const _RequestToShipRewardDialog({
    required this.itemName,
    required this.onConfirm,
    required this.onCancel,
  });

  final String itemName;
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
            const _DialogTitle(title: 'Confirm Reward Shipping'),
            const SizedBox(height: 32),
            Column(
              children: [
                Text(
                  'You are about to request the shipping of $itemName',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                _DialogConfirmButton(onConfirm: onConfirm),
                const SizedBox(height: 8),
                _DialogCancelButton(buttonText: 'Cancel', onCancel: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SelfRedeemConfirmationDialog extends StatelessWidget {
  const _SelfRedeemConfirmationDialog({
    required this.itemName,
    required this.onConfirm,
    required this.onCancel,
  });

  final String itemName;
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
            const _DialogTitle(title: 'Confirm Redemption'),
            const SizedBox(height: 32),
            Column(
              children: [
                Text(
                  itemName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Please make sure to read the redemption conditions before proceeding.',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                _DialogConfirmButton(onConfirm: onConfirm),
                const SizedBox(height: 8),
                _DialogCancelButton(buttonText: 'Cancel', onCancel: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StaffRedeemConfirmationDialog extends StatelessWidget {
  const _StaffRedeemConfirmationDialog({
    required this.item,
    required this.onLocationTap,
    required this.onCancel,
  });

  final BackpackItemModel item;
  final VoidCallback onLocationTap;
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
            Column(
              children: [
                Text(
                  item.itemName.getLocalizedName(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 32),
                _buildQrCodePlaceholder(),
                const SizedBox(height: 32),
                const Text(
                  'Show this QR code to staff to redeem your item At',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
            Column(
              children: [
                _buildLocationButton(context),
                const SizedBox(height: 16),
                _DialogCancelButton(
                    buttonText: 'Back to Item Detail Page', onCancel: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }

  SizedBox _buildLocationButton(BuildContext context) {
    return SizedBox(
      child: ElevatedButton.icon(
        onPressed: onLocationTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.theme.colorScheme.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: const Icon(Icons.location_on_outlined),
        label: Text(
          item.redeemLocationAddress ?? 'Unknown Location',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildQrCodePlaceholder() {
    return Container(
      width: 150,
      height: 150,
      color: Colors.grey[300],
      child: const Center(
        child: Icon(
          Icons.qr_code,
          size: 64,
          color: Colors.grey,
        ),
      ),
    );
  }
}

// dialogs

class _DialogTitle extends StatelessWidget {
  const _DialogTitle({
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w400,
      ),
      textAlign: TextAlign.center,
    );
  }
}

class _DialogConfirmButton extends StatelessWidget {
  const _DialogConfirmButton({
    required this.onConfirm,
  });

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
    );
  }
}

class _DialogCancelButton extends StatelessWidget {
  const _DialogCancelButton({
    required this.onCancel,
    required this.buttonText,
  });

  final String buttonText;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
