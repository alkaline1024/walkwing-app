import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/data/models/shop_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/expire_countdown.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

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
            LucideIcons.archive,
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
                item.itemName.getLocalizedName(),
                style: context.theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 6), // Reduced spacing
              Text(
                item.itemDescription.getLocalizedName(),
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Purchase date
          Row(
            children: [
              Icon(
                LucideIcons.calendarDays,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6), // Reduced spacing
              Text(
                _formatLocalizedDate(item.purchaseDate),
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Shop name
          Row(
            children: [
              Icon(
                LucideIcons.store,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6), // Reduced spacing
              Text(
                item.shopNameDisplay.getLocalizedName(),
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12), // Reduced spacing

          // Point information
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
                  'Point Information',
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6), // Reduced spacing
                if (item.price == 0 && item.carbonPrice == 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Point:',
                      ),
                      Text(
                        'FREE',
                        style: context.theme.textTheme.bodyMedium?.copyWith(
                          color: context.theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                else if (item.price > 0) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Point:',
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
                ] else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Carbon Point:',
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
                      item.localizedRedeemMethod(context.l10n),
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: context.theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (!item.isRedeemable && item.isShippable) ...[
                  const SizedBox(height: 3), // Reduced spacing
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Shipping Status:',
                      ),
                      Text(
                        item.localizedShippingStatus(context.l10n),
                        style: context.theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: // Not request to ship yet
                              item.apiModel.shippingInfo == null
                                  ? context.theme.colorScheme.onSurface
                                  // Shipping In Progress
                                  : item.shippingInfo?.status ==
                                          ShippingInfoStatus.shipped
                                      ? context.theme.colorScheme.secondary
                                      // Shipping Completed
                                      : (item.shippingInfo?.status ==
                                              ShippingInfoStatus.received
                                          ? Colors.green
                                          // Shipping Requested
                                          : context
                                              .theme.colorScheme.onSurface),
                        ),
                      ),
                    ],
                  ),
                ],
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
                            ? _formatDateWithTime(item.redeemedDate!)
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
          // Enter address to ship
          if (item.isShippable &&
              !item.isRedeemed &&
              !item.isRedeemable &&
              !controller.isUserAddressFilled())
            ..._buildWidgetsEnterAddressToShip(context, item)
          // Request to ship reward
          else if (item.isShippable &&
              !item.isRedeemable &&
              controller.isUserAddressFilled())
            ..._buildWidgetsRequestToShipReward(context, item)
          // Self redeem
          else if (item.isRedeemable && item.isRedeemByYourself)
            ..._buildWidgetsSelfRedeemBar(context, item)
          // Staff redeem
          else if (item.isRedeemable && !item.isRedeemByYourself)
            ..._buildWidgetsStaffRedeemBar(context, item)
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 12, top: 4),
                  child: const Text(
                    'This reward is unredeemable and non-shippable.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13, // Reduced font size
                      fontFamily: 'Roboto Condensed',
                    ),
                    textAlign: TextAlign.center,
                  ),
                )
              ],
            )
        ],
      ),
    );
  }

  // Build the widgets for entering the shipping address incase of user didn't save or enter their address yet
  List<Widget> _buildWidgetsEnterAddressToShip(
    BuildContext context,
    BackpackItemModel item,
  ) {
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
            // Navigate to edit address page
            final result = await Get.toNamed(AppRoutes.EDIT_ADDRESS);

            // Refresh backpack item details UI when user saves address
            if (result != null && result == true) {
              controller.refreshBackpackItemDetailPage(item);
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
            style: context.theme.textTheme.titleLarge?.copyWith(
              color: context.theme.colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    ];
  }

  // Build the widgets for requesting to ship the reward
  List<Widget> _buildWidgetsRequestToShipReward(
    BuildContext context,
    BackpackItemModel item,
  ) {
    // Check if the item is shipping requested
    if (item.isShippingRequested) {
      return [
        Text(
          item.trackingNumber != null
              ? 'Tracking No. ${item.trackingNumber}'
              : 'No Tracking Number',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontFamily: 'Roboto Condensed',
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6),
          alignment: Alignment.center,
          child: Text(
            item.localizedShippingStatus(context.l10n),
            style: context.theme.textTheme.titleLarge?.copyWith(
              color: item.shippingInfo?.status == ShippingInfoStatus.shipped
                  ? context.theme.colorScheme.secondary
                  : (item.shippingInfo?.status == ShippingInfoStatus.received
                      ? Colors.green
                      : context.theme.colorScheme.onSurface),
            ),
          ),
        ),
      ];
    }
    // Item is not redeemed
    else {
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
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: context.theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      ];
    }
  }

  // Build the widgets for self redeeming the item
  List<Widget> _buildWidgetsSelfRedeemBar(
    BuildContext context,
    BackpackItemModel item,
  ) {
    log('DateTime.now():  ${DateTime.now()}');
    log('item.redeemCodeExpiredDate: ${item.redeemCodeExpiredDate}');
    log('_isCodeExpired: ${_isCodeExpired(item)}');
    if (item.isRedeemed || _isCodeExpired(item)) {
      return [
        Text(
          item.redeemCodeExpiredDate != null
              ? 'The code expired at ${_formatDateWithTime(item.redeemCodeExpiredDate!)}'
              : 'No code expiration date',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontFamily: 'Roboto Condensed',
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.grey[800],
          ),
          child: Text(
            item.redeemedDate != null
                ? 'Redeemed at ${_formatDateWithTime(item.redeemedDate!)}'
                : 'Item has been redeemed',
            style: context.theme.textTheme.titleLarge?.copyWith(
              color: context.theme.colorScheme.onSurface,
            ),
          ),
        ),
      ];
    } else if (item.redeemCode != null) {
      return [
        const Text(
          'Please show the code below to staff within 5 minutes',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontFamily: 'Roboto Condensed',
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        const Text(
          'Code expires when the timer runs out.',
          style: TextStyle(
            color: Colors.red,
            fontSize: 13,
            fontFamily: 'Roboto Condensed',
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        Text(
          item.redeemCode != null ? item.redeemCode! : 'No code',
          style: TextStyle(
            color: context.theme.colorScheme.primary,
            fontSize: 26,
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white,
            ),
            color: context.theme.colorScheme.surface,
          ),
          child: item.redeemCodeExpiredDate != null
              ? ExpireCountdown(expiredAt: item.redeemCodeExpiredDate!)
              : Text(
                  'No expiration date',
                  style: context.theme.textTheme.titleLarge?.copyWith(
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),
        ),
      ];
    }
    // Item is not redeemed and not requested to redeem
    else {
      return [
        _RedeemMethodText(
          isSelf: item.isRedeemByYourself,
          color: context.theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (item.isRedeemByYourself) {
                _showSelfRedeemConfirmationDialog(item);
              } else {
                controller.requestToScanBackpackShopItem(item.id);
                _showStaffRedeemConfirmationDialog(item);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.theme.colorScheme.primary,
              foregroundColor: context.theme.colorScheme.surface,
              padding: const EdgeInsets.symmetric(
                vertical: 6,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'Redeem',
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: context.theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      ];
    }
  }

  // Build the widgets for staff redeeming the item
  List<Widget> _buildWidgetsStaffRedeemBar(
    BuildContext context,
    BackpackItemModel item,
  ) {
    if (item.isRedeemed) {
      return [
        _RedeemMethodText(
          isSelf: item.isRedeemByYourself,
          color: context.theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.grey[800],
          ),
          child: Text(
            item.redeemedDate != null
                ? 'Redeemed at ${_formatDateWithTime(item.redeemedDate!)}'
                : 'Item has been redeemed',
            style: context.theme.textTheme.titleLarge?.copyWith(
              color: context.theme.colorScheme.onSurface,
            ),
          ),
        ),
      ];
    }
    // Item is not redeemed
    else {
      return [
        _RedeemMethodText(
          isSelf: item.isRedeemByYourself,
          color: context.theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              await controller.requestToScanBackpackShopItem(item.id);
              _showStaffRedeemConfirmationDialog(item);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.theme.colorScheme.primary,
              foregroundColor: context.theme.colorScheme.surface,
              padding: const EdgeInsets.symmetric(
                vertical: 6,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'Redeem',
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: context.theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      ];
    }
  }

  void _showRequestToShipRewardDialog(BackpackItemModel item) {
    Get.dialog(_GenericDialog(
      title: 'Confirm Reward Shipping',
      content: Text(
        'You are about to request the shipping of ${item.itemName}',
        style: const TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.w400),
        textAlign: TextAlign.center,
      ),
      actions: [
        _DialogButton(
          text: 'Confirm',
          onPressed: () async {
            Get.back();
            final result =
                await controller.requestToShipBackpackShopItem(item.id);
            if (result is Ok<BackpackItemModel>) {
              _showSuccessfulDialog('Request Successful', item: result.value);
            }
          },
          filled: true,
        ),
        const SizedBox(height: 8),
        _DialogButton(text: 'Cancel', onPressed: () async => Get.back()),
      ],
    ));
  }

  void _showSelfRedeemConfirmationDialog(BackpackItemModel item) {
    Get.dialog(_GenericDialog(
      title: 'Confirm Redemption',
      content: Column(
        children: [
          Text(
            item.itemName.getLocalizedName(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Please make sure to read the redemption conditions before proceeding.',
            style: TextStyle(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        _DialogButton(
            text: 'Confirm',
            onPressed: () {
              Get.back();
              controller.requestToRedeemBackpackShopItem(item.id);
            },
            filled: true),
        const SizedBox(height: 8),
        _DialogButton(text: 'Cancel', onPressed: () async => Get.back()),
      ],
    ));
  }

  void _showStaffRedeemConfirmationDialog(BackpackItemModel item) {
    Get.dialog(
      _StaffRedeemConfirmationDialog(
        item: item,
        onLocationTap: () {},
        onGoBack: () async => Get.back(),
      ),
    );
  }

  void _showSuccessfulDialog(String title, {required BackpackItemModel item}) {
    Get.dialog(_GenericDialog(
      title: title,
      content: Center(
        child: Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF01DF71), width: 3),
          ),
          child: const Center(
            child: Icon(LucideIcons.check, color: Color(0xFF01DF71), size: 56),
          ),
        ),
      ),
      actions: [
        _DialogButton(
          text: 'Back to Item Detail Page',
          onPressed: () {
            Get.back();
            controller.refreshBackpackItemDetailPage(item);
          },
        ),
      ],
    ));
  }

  String _formatLocalizedDate(DateTime date) {
    return DateFormatter.formatLocalizedDate(date);
  }

  String _formatDateWithTime(DateTime date) {
    return DateFormatter.formatDateWithTime(date);
  }

  bool _isCodeExpired(BackpackItemModel item) {
    final redeemCodeExpiredDate = item.redeemCodeExpiredDate;
    if (redeemCodeExpiredDate == null) return false;
    return redeemCodeExpiredDate.isBefore(DateTime.now());
  }
}

// helper widget

class _RedeemMethodText extends StatelessWidget {
  const _RedeemMethodText({required this.isSelf, required this.color});

  final bool isSelf;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: 'Redeem Method: ',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontFamily: 'Roboto Condensed',
        ),
        children: [
          TextSpan(
            text: isSelf ? 'Self Redeem' : 'Staff Redeem',
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontFamily: 'Roboto Condensed',
            ),
          ),
        ],
      ),
    );
  }
}

// helper widget

// dialogs

class _GenericDialog extends StatelessWidget {
  const _GenericDialog({
    required this.title,
    required this.actions,
    this.content,
  });

  final String title;
  final Widget? content;
  final List<Widget> actions;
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
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w400),
                textAlign: TextAlign.center),
            if (content != null) ...[const SizedBox(height: 32), content!],
            const SizedBox(height: 32),
            ...actions,
          ],
        ),
      ),
    );
  }
}

class _StaffRedeemConfirmationDialog extends GetView<BackpackController> {
  const _StaffRedeemConfirmationDialog({
    required this.item,
    required this.onLocationTap,
    required this.onGoBack,
  });

  final BackpackItemModel item;
  final VoidCallback onLocationTap;
  final VoidCallback onGoBack;

  @override
  Widget build(BuildContext context) {
    final redeemLocationAddress =
        item.redeemLocation?.address?.getLocalizedName() ?? 'No location';
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
            _buildQrCode(),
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
            if (redeemLocationAddress.isNotEmpty)
              _buildLocationButton(context, redeemLocationAddress)
            else
              const SizedBox.shrink(),
            const SizedBox(height: 16),
            _DialogButton(
              text: 'Back to Item Detail Page',
              onPressed: onGoBack,
            ),
          ],
        ),
      ),
    );
  }

  SizedBox _buildLocationButton(BuildContext context, String address) {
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
        icon: const Icon(LucideIcons.mapPin),
        label: Text(
          address,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildQrCode() => Obx(
        () {
          if (controller.isRequestingToScan.value) {
            return const CircularProgressIndicator();
          }

          if (controller.requestToScanError.value.isNotEmpty) {
            return Text(
              controller.requestToScanError.value,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            );
          }

          if (controller.requestToScanResponse.value == null) {
            return const Text(
              'Failed to generate QR code',
              style: TextStyle(
                color: Colors.red,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            );
          }

          return Container(
            width: 150,
            height: 150,
            color: Colors.grey[300],
            child: Center(
              child: QrImageView(
                data: jsonEncode(
                  controller.requestToScanResponse.value!.apiModel.toJson(),
                ),
                size: 133,
              ),
            ),
          );
        },
      );
}

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.text,
    required this.onPressed,
    this.filled = false,
  });

  final String text;
  final VoidCallback onPressed;
  final bool filled;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: filled
          ? ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.theme.colorScheme.primary,
                foregroundColor: context.theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(text,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w400)),
              ),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(text,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w400)),
              ),
            ),
    );
  }
}

// dialogs
