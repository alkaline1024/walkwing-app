import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/challenges/challenge_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/generated/app_localizations.dart';
import 'package:walkwing/l10n/l10n.dart';

class ChallengePage extends GetView<ChallengeController> {
  const ChallengePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Challenges',
      child: Column(
        spacing: 10,
        children: [
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              onPressed: () {
                // TODO (dev): Handle organize challenges action
                Get.snackbar(
                  'Work in Progress',
                  'Organize Challenges feature is work in progress',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.theme.colorScheme.primary,
                foregroundColor: context.theme.colorScheme.onPrimary,
              ),
              child: const Text(
                'Interested in organizing Challenges? Click Here',
              ),
            ),
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: _ChallengeGrid(),
            ),
          ),
          const BottomNavBar(currentIndex: 2),
        ],
      ),
    );
  }
}

class _ChallengeGrid extends GetView<ChallengeController> {
  const _ChallengeGrid();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error.value.toString().contains('not found')) {
          return Center(
            child: Text(
              l10n.challengeNotFound,
              style: context.textTheme.bodyMedium,
            ),
          );
        } else if (controller.error.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => controller.loadChallenges(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.challenges.isEmpty) {
          return Center(child: Text(l10n.challengeNotFound));
        }

        return RefreshIndicator(
          onRefresh: () async {
            await controller.loadChallenges();
          },
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
            itemCount: controller.challenges.length,
            itemBuilder: (context, index) {
              final challenge = controller.challenges[index];
              return _ChallengeCard(challenge: challenge);
            },
          ),
        );
      },
    );
  }
}

class _ChallengeCard extends GetView<ChallengeController> {
  const _ChallengeCard({
    required this.challenge,
  });

  final ChallengeModel challenge;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        // Reset terms and conditions acceptance state
        controller.isAcceptTermssAndConditions.value = false;

        // Navigate based on challenge status
        if (challenge.isEnded) {
          controller.navigateToChallengeLeaderboard(challenge);
        } else {
          controller.navigateToChallengeDetail(challenge);
        }
      },
      child: Card(
        color: context.theme.colorScheme.surfaceContainer,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: _buildImage(),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Text(
                challenge.name,
                style: context.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: Text(
                challenge.challengeStatus,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: challenge.isOngoing
                      ? context.theme.colorScheme.primary
                      : context.theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Image.network(
      challenge.imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                : null,
            valueColor: AlwaysStoppedAnimation<Color>(
              context.theme.colorScheme.primary,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          color: context.theme.colorScheme.surfaceContainerHighest,
          child: Icon(
            LucideIcons.imageOff,
            color: context.theme.colorScheme.onSurface.withOpacity(0.6),
            size: 30,
          ),
        );
      },
    );
  }
}
