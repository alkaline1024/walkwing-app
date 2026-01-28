import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/gashapon_machine_detail_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';

class GashaponMachineDetailPage
    extends GetView<GashaponMachineDetailController> {
  const GashaponMachineDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      title: 'Gashapons',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _GashaponMachineImageAndTextStatus(),
                  _GashaponMachineDetails(),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: _GashaponRewardTable(),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
          _RollBar(),
        ],
      ),
    );
  }
}

class _GashaponMachineImageAndTextStatus
    extends GetView<GashaponMachineDetailController> {
  const _GashaponMachineImageAndTextStatus();

  @override
  Widget build(BuildContext context) {
    final gashaponMachine = controller.gashaponMachine;
    if (gashaponMachine == null) return const SizedBox.shrink();
    return SizedBox(
      width: double.infinity,
      height: 300,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            // Main image or fallback
            Positioned.fill(
              child: gashaponMachine.imageUrl.isNotEmpty
                  ? Image.network(
                      gashaponMachine.imageUrl,
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 300,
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
                      height: 300,
                      color: Colors.grey[800],
                      child: const Icon(
                        LucideIcons.archive,
                        color: Colors.white,
                        size: 80,
                      ),
                    ),
            ),
            // Ongoing status at top right
            if (controller.gashaponMachine != null &&
                controller.gashaponMachine!.isOngoing)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: .85),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'Ongoing',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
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

class _GashaponMachineDetails extends GetView<GashaponMachineDetailController> {
  const _GashaponMachineDetails();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 16,
      children: [
        _GashaponMachineNameAndPurchaseLimit(),
      ],
    );
  }
}

class _GashaponMachineNameAndPurchaseLimit
    extends GetView<GashaponMachineDetailController> {
  const _GashaponMachineNameAndPurchaseLimit();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          controller.gashaponMachineName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        RichText(
          text: TextSpan(
            text: 'Purchase Limit: ',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            children: [
              TextSpan(
                text: formatNumber(controller.gashaponMachinePurchaseLimit),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: context.theme.colorScheme.primary,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class _GashaponRewardTable extends GetView<GashaponMachineDetailController> {
  const _GashaponRewardTable();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.gashaponRewards.isEmpty) {
        return Column(
          children: [
            const Text('No rewards available'),
            if (controller.error.value.isNotEmpty)
              Text(
                'Error: ${controller.error.value}',
                style: const TextStyle(color: Colors.red),
              )
            else
              const SizedBox.shrink(),
          ],
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: const Color(0xFF232323),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(8),
            bottomRight: Radius.circular(8),
          ),
          border: Border.all(color: Colors.transparent),
        ),
        child: Column(
          children: [
            // Header
            _buildHeader(context),
            // Divider below header
            _buildDivider(),
            // Data rows
            ...controller.gashaponRewards.asMap().entries.map((entry) {
              final i = entry.key;
              final reward = entry.value;
              return _buildDataRow(reward, i);
            }),
          ],
        ),
      );
    });
  }

  Container _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF232323),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Reward',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.theme.colorScheme.secondary,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Chance',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.theme.colorScheme.secondary,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column _buildDataRow(GashaponRewardModel reward, int i) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          color: const Color(0xFF232323),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: _BuildImageWidget(
                        imageUrl: reward.imageUrl,
                        width: 60,
                        height: 60,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        reward.gashaponItemName,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 13),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Text(
                  '${formatNumber(reward.chancePercentage, maxDecimal: 2)}%',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        // Divider between rows (except last)
        if (i != controller.gashaponRewards.length - 1) _buildDivider(),
      ],
    );
  }

  Container _buildDivider() {
    return Container(
      height: 1,
      color: Colors.white.withValues(alpha: .15),
    );
  }
}

class _RollBar extends GetView<GashaponMachineDetailController> {
  const _RollBar();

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
          _RollButton(),
        ],
      ),
    );
  }
}

class _BalanceAndCost extends GetView<GashaponMachineDetailController> {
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
                  text: controller.gashaponMachineCarbonPoint > 0
                      ? '${formatCarbonPoint(controller.userCarbonBalance.value)}'
                      : '${formatWalkWingPoint(controller.userPointBalance.value)}',
                  style: TextStyle(
                    color: context.theme.colorScheme.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: (controller.gashaponMachineCarbonPoint > 0)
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
                if (controller.gashaponMachinePoint == 0 &&
                    controller.gashaponMachineCarbonPoint == 0)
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
                    text: controller.gashaponMachinePoint > 0
                        ? '${formatWalkWingPoint(controller.gashaponMachinePoint)}'
                        : '${formatCarbonPoint(controller.gashaponMachineCarbonPoint)}',
                    style: TextStyle(
                      color: context.theme.colorScheme.secondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: (controller.gashaponMachinePoint > 0)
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

class _RollButton extends GetView<GashaponMachineDetailController> {
  const _RollButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Obx(
        () => ElevatedButton(
          onPressed: controller.canRoll && !controller.isRolling.value
              ? () => showRollConfirmationDialog(controller.gashaponMachine)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: context.theme.colorScheme.primary,
            foregroundColor: context.theme.colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: controller.isRolling.value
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
                  'Roll',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                  ),
                ),
        ),
      ),
    );
  }

  void showRollConfirmationDialog(GashaponMachineModel? gashaponMachine) {
    if (gashaponMachine == null) return;

    Get.dialog(
      _RollConfirmationDialog(
        gashaponMachineName: gashaponMachine.name,
        price: gashaponMachine.price,
        carbonPrice: gashaponMachine.carbonPrice,
        onConfirm: () {
          Get.back(); // Close dialog
          controller.rollGashaponMachine().then((result) {
            switch (result) {
              case Ok():
                showRollSuccessDialog();
              case Error():
                showRollErrorDialog(extractErrorDetail(result.error));
            }
          });
        },
        onCancel: () async => Get.back(),
      ),
    );
  }

  void showRollErrorDialog(String error) {
    // Show error dialog
    Get.dialog(
      AlertDialog(
        title: const Text('Error'),
        content: Text('Failed to roll gashapon machine: $error'),
        actions: [
          TextButton(
            onPressed: () => Get.back<void>(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void showRollSuccessDialog() {
    Get.dialog(
      _RollSuccessDialog(
        itemName: controller.lastRolledRewardItem.value!.itemName,
        imageUrl: controller.lastRolledRewardItem.value!.imageUrl,
        onGoToBackpack: () => Get.offAllNamed(AppRoutes.BACKPACK,
            arguments: controller.lastRolledRewardItem.value),
        onUseNow: () => controller.onUseNow(),
        onBackToShop: () => Get.offAllNamed(AppRoutes.GASHAPON_MACHINES),
      ),
      barrierDismissible: false,
    );
  }
}

// dialogs

class _RollConfirmationDialog extends StatelessWidget {
  const _RollConfirmationDialog({
    required this.gashaponMachineName,
    required this.price,
    required this.carbonPrice,
    required this.onConfirm,
    required this.onCancel,
  });

  final String gashaponMachineName;
  final int price;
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
              'Confirm Roll',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 32),
            Column(
              children: [
                const Text('You are about to roll',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    )),
                Text(
                  gashaponMachineName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    children: [
                      if (price == 0 && carbonPrice == 0)
                        const TextSpan(
                          text: 'FREE',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      else if (carbonPrice > 0) ...[
                        const TextSpan(
                          text: 'Cost ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: '${formatCarbonPoint(carbonPrice)} ',
                          style: TextStyle(
                            color: context.theme.colorScheme.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const TextSpan(
                          text: r'$CC Points',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ] else ...[
                        const TextSpan(
                          text: 'Cost ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: '${formatWalkWingPoint(price)} ',
                          style: TextStyle(
                            color: context.theme.colorScheme.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const TextSpan(
                          text: r'$WW Points',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ]
                    ],
                  ),
                )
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

class _RollSuccessDialog extends StatelessWidget {
  const _RollSuccessDialog({
    required this.itemName,
    required this.imageUrl,
    required this.onGoToBackpack,
    required this.onUseNow,
    required this.onBackToShop,
  });

  final String itemName;
  final String imageUrl;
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
              'Reward Received!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Congratulations! You received',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 8),
            _BuildImageWidget(imageUrl: imageUrl, width: 96, height: 96),
            const SizedBox(height: 8),
            Text(
              itemName,
              style: TextStyle(
                color: context.theme.colorScheme.primary,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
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
                        'Back to Gashapons',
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

// build image widget
class _BuildImageWidget extends StatelessWidget {
  const _BuildImageWidget({
    required this.imageUrl,
    this.width,
    this.height,
  });

  final String imageUrl;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: Colors.white,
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
          width: width,
          height: height,
          color: Colors.white,
          child: const Icon(
            LucideIcons.archive,
            color: Colors.grey,
            size: 20,
          ),
        );
      },
    );
  }
}
