import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/challenges/challenge_gashapon_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_gashapon_roll_confirm_modal.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_gashapon_roll_success_modal.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_nav_bar.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';

class ChallengeGashaponPage extends GetView<ChallengeGashaponController> {
  const ChallengeGashaponPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Challenges',
      child: Obx(
        () {
          // If challenge is null (should not happen), show error message
          if (controller.challenge.value == null) {
            return const Center(
              child: Text(
                'Challenge not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await controller.refreshGashapon(controller.challenge.value!.id);
            },
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: _GashaponDetails(
                      challenge: controller.challenge.value,
                    ),
                  ),
                ),
                ChallengeBottomNavBar(
                  challenge: controller.challenge.value!,
                  currentIndex: 3,
                  isClaimRewardsAndViewResultsClicked:
                      controller.isClaimRewardsAndViewResultsClicked.value,
                  availableRolls: formatNumber(controller.availableRolls.value),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _GashaponDetails extends GetView<ChallengeGashaponController> {
  const _GashaponDetails({
    required this.challenge,
  });

  final ChallengeWithJoinedTeamModel? challenge;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.error.value != null) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Error: ${controller.error.value}',
                style: const TextStyle(color: Colors.red),
              ),
              ElevatedButton(
                onPressed: () =>
                    controller.refreshGashapon(controller.challenge.value!.id),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      return Column(
        children: [
          _buildGashaponMachineImage(
            context,
            controller.gashaponMachine.value!,
          ),
          const SizedBox(height: 16),
          // Gashapon Machine Name
          Text(
            controller.gashaponMachine.value!.name,
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),

          if (challenge!.isEnded) ...[
            _buildAvailableRollsText(
              context,
              text: formatNumber(controller.availableRolls.value),
            ),
            _RollButton(
              availableRolls: controller.availableRolls.value,
              challenge: challenge!,
            ),
            const SizedBox(height: 16),
          ],

          const _GashaponRewardTable(),
          const SizedBox(height: 24),
        ],
      );
    });
  }

  Widget _buildGashaponMachineImage(
    BuildContext context,
    GashaponMachineModel gashaponMachine,
  ) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF232323),
      ),
      child: gashaponMachine.imageUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                gashaponMachine.imageUrl,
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
            color: Colors.white,
            size: 48,
          ),
          const SizedBox(height: 8),
          Text(
            'No Image Available',
            style: context.theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableRollsText(
    BuildContext context, {
    required String text,
  }) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Available Rolls: ',
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white,
            ),
          ),
          TextSpan(
            text: text,
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: context.theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _GashaponRewardTable extends GetView<ChallengeGashaponController> {
  const _GashaponRewardTable();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.gashaponRewards.isEmpty) {
          return Column(
            children: [
              const Text('No rewards available'),
              if (controller.gashaponRewardError.value != null)
                Text(
                  'Error: ${controller.gashaponRewardError.value}',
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
                return _buildDataRow(context, reward, i);
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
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
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: context.theme.colorScheme.secondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Chance',
              textAlign: TextAlign.center,
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: context.theme.colorScheme.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataRow(
    BuildContext context,
    GashaponRewardModel reward,
    int i,
  ) {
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
                      child: _buildRewardImage(
                        context,
                        reward.imageUrl,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        reward.gashaponItemName,
                        style: context.theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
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
                  style: context.theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                  ),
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

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: Colors.white.withValues(alpha: .15),
    );
  }

  Widget _buildRewardImage(BuildContext context, String imageUrl) {
    return Image.network(
      imageUrl,
      width: 60,
      height: 60,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: 60,
          height: 60,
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
          width: 60,
          height: 60,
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

class _RollButton extends GetView<ChallengeGashaponController> {
  const _RollButton({
    required this.availableRolls,
    required this.challenge,
  });

  final int availableRolls;
  final ChallengeWithJoinedTeamModel challenge;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (controller.isRolling.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: (availableRolls > 0 && challenge.isEnded)
                ? () {
                    late final bool rollSuccess;
                    // Confirm before rolling
                    // Show confirm dialog
                    Get.dialog(
                      ChallengeGashaponRollConfirmModal(
                        gashaponMachineName:
                            controller.gashaponMachine.value!.name,
                        onConfirm: () async {
                          Get.back(); // Close dialog
                          rollSuccess = await controller.rollGashaponMachine();

                          if (rollSuccess) {
                            final rolledItem =
                                controller.lastRolledRewardItem.value!;
                            // Show success modal
                            await Get.dialog(
                              ChallengeGashaponRollSuccessModal(
                                imgUrl: controller
                                    .lastRolledRewardItem.value!.imageUrl,
                                itemName: rolledItem.itemName,
                                onGoToBackpack: () => Get.offAllNamed(
                                  AppRoutes.BACKPACK,
                                  arguments: rolledItem,
                                ),
                                onUseNow: () => controller.onUseNow(),
                                onGoBack: () => Get.back<void>(),
                                goBackTitle: 'Back to Gashapon',
                              ),
                            );
                            // Refresh gashapon data
                            await controller.refreshGashapon(challenge.id);
                          }
                        },
                        onCancel: () async {
                          Get.back();
                        },
                      ),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.theme.colorScheme.primary,
              foregroundColor: context.theme.colorScheme.surface,
              padding: const EdgeInsets.symmetric(
                vertical: 6,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              disabledBackgroundColor: Colors.grey[800],
            ),
            child: Text(
              'Roll',
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: availableRolls > 0
                    ? context.theme.colorScheme.onPrimary
                    : Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
}
