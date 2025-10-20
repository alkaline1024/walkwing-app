import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_gashapon_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenge_nav_bar.dart';

class ChallengeGashaponPage extends GetView<ChallengeGashaponController> {
  const ChallengeGashaponPage({super.key});

  @override
  Widget build(BuildContext context) {
    final challengeId = Get.arguments as String?;

    return MainLayout(
      title: 'Challenges',
      child: Obx(
        () {
          if (controller.isChallengeLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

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
              await controller.refreshGashapon(challengeId!);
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
            '${controller.gashaponMachine.value!.name}',
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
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
        color: Colors.white,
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
            Icons.inventory,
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
}

class _GashaponRewardTable extends GetView<ChallengeGashaponController> {
  const _GashaponRewardTable();

  @override
  Widget build(BuildContext context) {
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

  Widget _buildDataRow(
      BuildContext context, GashaponRewardModel reward, int i) {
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
                  '${reward.chancePercentage}%',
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
            Icons.inventory,
            color: Colors.grey,
            size: 20,
          ),
        );
      },
    );
  }
}
