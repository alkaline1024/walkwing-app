import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/challenges/challenge_detail_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_nav_bar.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';

class ChallengeDetailPage extends GetView<ChallengeDetailController> {
  const ChallengeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Challenges',
      child: Obx(
        () {
          // If navigated from challenge list page, show loading indicator entry screen while fetching challenge by ID
          if (controller.isNavigatedFromChallengeListPage.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // If challenge ID is null (should not happen), show error message
          if (controller.challenge.value == null) {
            return const Center(
              child: Text(
                'Challenge not found',
                style: TextStyle(color: Colors.white),
              ),
            );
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
                    onPressed: () => controller
                        .refreshChallengeDetail(controller.challenge.value!.id),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Stack(
            children: [
              RefreshIndicator(
                onRefresh: () async {
                  await controller
                      .refreshChallengeDetail(controller.challenge.value!.id);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildChallengeImage(
                              context,
                              controller.challenge.value!,
                            ),
                            _buildChallengeDetails(
                              context,
                              controller.challenge.value!,
                            ),
                            const SizedBox(height: 24),
                            _buildChallengeRewardTable(
                              context,
                              controller.challenge.value!,
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                    ChallengeBottomNavBar(
                      challenge: controller.challenge.value!,
                      currentIndex: 1,
                      isClaimRewardsAndViewResultsClicked:
                          controller.isClaimRewardsAndViewResultsClicked.value,
                    ),
                  ],
                ),
              ),

              // Loading overlay
              if (controller.isLoading.value)
                Positioned.fill(
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: .5),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildChallengeImage(
    BuildContext context,
    ChallengeWithJoinedTeamModel challenge,
  ) {
    return Container(
      height: 329.5,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: challenge.imageUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                challenge.imageUrl,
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
            LucideIcons.swords,
            color: Colors.white,
            size: 48, // Reduced size
          ),
          const SizedBox(height: 8), // Reduced spacing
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

  Widget _buildChallengeDetails(
    BuildContext context,
    ChallengeWithJoinedTeamModel challenge,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Challenge name and description
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                challenge.name.getLocalizedName(),
                style: context.theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 6),
              Text(
                challenge.description.getLocalizedName(),
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Challenge registration period
          Row(
            children: [
              Icon(
                LucideIcons.userPlus,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Registration Date ${_formatLocalizedDate(challenge.api.registrationStartedDate)} - ${_formatLocalizedDate(challenge.api.registrationEndedDate)}',
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Challenge period
          Row(
            children: [
              Icon(
                LucideIcons.calendarDays,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Challenge Date ${_formatLocalizedDate(challenge.api.challengeStartedDate)} - ${_formatLocalizedDate(challenge.api.challengeEndedDate)}',
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Reward earn info
          Row(
            children: [
              Icon(
                LucideIcons.trophy,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  challenge.additionalRewardInfo.getLocalizedName(),
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Location info (if available)

          Row(
            children: [
              Icon(
                LucideIcons.mapPin,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  challenge.locationAddress ?? 'Unknown Location',
                  style: context.theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeRewardTable(
    BuildContext context,
    ChallengeWithJoinedTeamModel challenge,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reward',
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: context.theme.colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Participants will receive a number of rolls to use in the gashapon based on their rank in this challenge.',
            style: context.theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 6),
          _ChallengeRewardTable(challenge: challenge),
        ],
      ),
    );
  }

  String _formatLocalizedDate(DateTime date) {
    return DateFormatter.formatLocalizedDate(date);
  }
}

class _ChallengeRewardTable extends StatelessWidget {
  const _ChallengeRewardTable({required this.challenge});

  final ChallengeWithJoinedTeamModel challenge;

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
          ...challenge.rewardTiers.asMap().entries.map((entry) {
            final i = entry.key;
            final reward = entry.value;
            return _buildDataRow(context, challenge, reward, i);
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
              'Rank Percentile',
              textAlign: TextAlign.center,
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: context.theme.colorScheme.secondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Number of Rolls',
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
    ChallengeWithJoinedTeamModel challenge,
    RewardTier reward,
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
                    Expanded(
                      child: Text(
                        'Top ${formatNumber(reward.rankFromPercent, maxDecimal: 2)}% - ${formatNumber(reward.rankToPercent, maxDecimal: 2)}%',
                        style: context.theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Text(
                  reward.rollAmount.toString(),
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
        if (i != challenge.rewardTiers.length - 1) _buildDivider(),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: Colors.white.withValues(alpha: .15),
    );
  }
}
