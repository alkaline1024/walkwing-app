import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenge_nav_bar.dart';
import 'package:walkwing/app/utils/date_utils.dart';

class ChallengeDetailPage extends GetView<ChallengeController> {
  const ChallengeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final challenge = Get.arguments as ChallengeModel?;

    return MainLayout(
      title: 'Challenges',
      child: Obx(
        () {
          // If challenge is null (should not happen), show error message
          if (challenge == null) {
            return const Center(
              child: Text(
                'Challenge not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return Stack(
            children: [
              RefreshIndicator(
                onRefresh: () async {
                  await controller.refreshChallengeDetail(challenge.id);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildChallengeImage(context, challenge),
                            _buildChallengeDetails(context, challenge),
                            const SizedBox(height: 24),
                            _buildChallengeRewardTable(context, challenge),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                    ChallengeBottomNavBar(
                      challenge: challenge,
                      currentIndex: 1,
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

  Widget _buildChallengeImage(BuildContext context, ChallengeModel challenge) {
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
            Icons.sports_martial_arts,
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
    ChallengeModel challenge,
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
                challenge.name,
                style: context.theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 6),
              Text(
                challenge.description,
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Challenge registration period
          Row(
            children: [
              Icon(
                Icons.person_add_alt_outlined,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                'Registration Date ${_formatLocalizedDate(challenge.api.registrationStartedDate)} - ${_formatLocalizedDate(challenge.api.registrationEndedDate)}',
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Challenge period
          Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                'Challenge Date ${_formatLocalizedDate(challenge.api.challengeStartedDate)} - ${_formatLocalizedDate(challenge.api.challengeEndedDate)}',
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Reward earn info
          Row(
            children: [
              Icon(
                Icons.emoji_events_outlined,
                color: context.theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                challenge.additionalRewardInfo,
                style: context.theme.textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Location info (if available)

          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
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
      BuildContext context, ChallengeModel challenge) {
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

  final ChallengeModel challenge;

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

  Widget _buildDataRow(BuildContext context, ChallengeModel challenge,
      RewardTier reward, int i) {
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
                        'Top ${reward.rankFromPercent.toStringAsFixed(2)}% - ${reward.rankToPercent.toStringAsFixed(2)}%',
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
