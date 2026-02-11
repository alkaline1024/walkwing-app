import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/challenges/challenge_leaderboard_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_nav_bar.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';

class ChallengeLeaderboardPage extends GetView<ChallengeLeaderboardController> {
  const ChallengeLeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Challenges',
      child: Obx(
        () {
          // If navigated from challenge list page, show loading indicator entry screen while fetching challenge by ID
          if (controller.isNavigatedFromChallengeListPage.value) {
            return const Center(child: CircularProgressIndicator());
          }

          // If challenge is null (should not happend), show error message
          if (controller.challenge.value == null) {
            return const Center(
              child: Text(
                'Challenge not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => {
              await controller
                  .refreshLeaderboard(controller.challenge.value!.id),
            },
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        if (!controller.challenge.value!.isEnded) ...[
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: _buildLeaderboardDetails(
                              context,
                              controller.challenge.value!,
                            ),
                          ),
                        ] else ...[
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: !controller
                                    .isClaimRewardsAndViewResultsClicked.value
                                ? _buildCongratulationBanner(
                                    context,
                                    controller.challenge.value!,
                                  )
                                : _buildChallengeEndedLeaderboard(context),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                ChallengeBottomNavBar(
                  challenge: controller.challenge.value!,
                  currentIndex: 2,
                  isClaimRewardsAndViewResultsClicked:
                      controller.isClaimRewardsAndViewResultsClicked.value,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLeaderboardDetails(
    BuildContext context,
    ChallengeWithJoinedTeamModel challenge,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 16,
      ),
      width: double.infinity,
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
          Text(
            challenge.name,
            style: context.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          _LeaderBoard(isJoinedChallenge: challenge.isJoined),
        ],
      ),
    );
  }

  Widget _buildCongratulationBanner(
    BuildContext context,
    ChallengeWithJoinedTeamModel challenge,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      width: double.infinity,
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
          Text(
            '${challenge.name} Completed!',
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.white),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 54),
          const _CongratulationBanner(),
        ],
      ),
    );
  }

  Widget _buildChallengeEndedLeaderboard(
    BuildContext context,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      width: double.infinity,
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
      child: const _ChallengeEndedLeaderboard(),
    );
  }
}

class _LeaderBoard extends GetView<ChallengeLeaderboardController> {
  const _LeaderBoard({required this.isJoinedChallenge});

  final bool isJoinedChallenge;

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
                onPressed: () => controller
                    .refreshLeaderboard(controller.challenge.value!.id),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      if (controller.leaderboard.isEmpty) {
        return const Center(child: Text('No leaderboard data available.'));
      }

      final teams = controller.leaderboard;
      if (teams.length < 2) {
        return const Center(
          child: Text('Leaderboard requires two teams or more.'),
        );
      }

      final firstRankTeam = controller.leaderboard[0];
      final secondRankTeam = controller.leaderboard[1];
      return Column(
        children: [
          // Team avatars and names
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTeamAvatar(
                context,
                color: Colors.cyanAccent,
                teamName: firstRankTeam.teamName,
              ),
              const Icon(LucideIcons.users, color: Colors.white, size: 32),
              _buildTeamAvatar(
                context,
                color: Colors.redAccent,
                teamName: secondRankTeam.teamName,
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Team total steps
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTeamSteps(context, firstRankTeam.totalSteps),
              const SizedBox(width: 32),
              _buildTeamSteps(context, secondRankTeam.totalSteps),
            ],
          ),

          // If user has joined the challenge, show user progress and team progress bar
          if (isJoinedChallenge) ...[
            const SizedBox(height: 16),
            // Linear progress bar for team steps
            _buildTeamStepsProgressBar(
              teamOneSteps: firstRankTeam.totalSteps,
              teamTwoSteps: secondRankTeam.totalSteps,
            ),
            const SizedBox(height: 10),
            _buildUserStepsProgress(
              context,
              rank: controller.userProgress.value?.rank ?? 0,
              username: controller.userName.value,
              steps: controller.userProgress.value?.totalSteps ?? 0,
            ),
          ],
          const SizedBox(height: 8),

          // Members list
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildMembersList(
                  context,
                  members: firstRankTeam.topMemberProgresses,
                  highlightColor: Colors.amber,
                  isJoinedChallenge: isJoinedChallenge,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildMembersList(
                  context,
                  members: secondRankTeam.topMemberProgresses,
                  highlightColor: Colors.amber,
                  isJoinedChallenge: isJoinedChallenge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      );
    });
  }

  Widget _buildTeamAvatar(
    BuildContext context, {
    required Color color,
    required String teamName,
  }) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 4),
            color: Colors.black,
          ),
          child: const Icon(LucideIcons.user, color: Colors.white, size: 40),
        ),
        const SizedBox(height: 4),
        Text(
          teamName,
          style: context.textTheme.bodyLarge?.copyWith(color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildTeamSteps(BuildContext context, int steps) {
    final formattedTotalSteps = NumberFormat.decimalPattern().format(steps);
    return Text(
      '$formattedTotalSteps Steps',
      style: context.textTheme.bodyLarge?.copyWith(color: Colors.white),
    );
  }

  Widget _buildMembersList(
    BuildContext context, {
    required List<UserChallengeProgressPublicView> members,
    required Color highlightColor,
    required bool isJoinedChallenge,
  }) {
    return Column(
      children: [
        if (isJoinedChallenge)
          Container(
            width: double.infinity,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.theme.colorScheme.primary),
            ),
            child: Text(
              '${members.length} Players',
              style: context.textTheme.bodyLarge?.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        const SizedBox(height: 4),
        Column(
          spacing: 4,
          children: List.generate(
            members.length,
            (index) {
              final member = members[index];
              final formattedTotalSteps =
                  NumberFormat.decimalPattern().format(member.totalSteps);

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: highlightColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${index + 1} ${member.user.username}',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: Colors.black,
                        ),
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      formattedTotalSteps,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTeamStepsProgressBar({
    required int teamOneSteps,
    required int teamTwoSteps,
    Color backgroundColor = Colors.redAccent,
    Color valueColor = Colors.cyanAccent,
  }) {
    return LinearProgressIndicator(
      value: _calculateTeamStepsRatio(teamOneSteps, teamTwoSteps),
      minHeight: 8,
      backgroundColor: backgroundColor,
      valueColor: AlwaysStoppedAnimation<Color>(valueColor),
      borderRadius: BorderRadius.circular(3),
    );
  }

  Widget _buildUserStepsProgress(
    BuildContext context, {
    required int rank,
    required String username,
    required int steps,
    Color borderColor = Colors.cyanAccent,
  }) {
    final formattedSteps = NumberFormat.decimalPattern().format(steps);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Text(
            '$rank',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              username,
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
              ),
              overflow: TextOverflow.visible,
            ),
          ),
          Text(
            formattedSteps,
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  double _calculateTeamStepsRatio(
    int teamOneSteps,
    int teamTwoSteps,
  ) {
    final totalSteps = teamOneSteps + teamTwoSteps;
    if (totalSteps == 0) return 0.5; // Avoid division by zero
    return teamOneSteps / totalSteps;
  }
}

class _CongratulationBanner extends GetView<ChallengeLeaderboardController> {
  const _CongratulationBanner();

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
                onPressed: () => controller
                    .refreshLeaderboard(controller.challenge.value!.id),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      if (controller.leaderboard.isEmpty) {
        return const Center(child: Text('No teams found.'));
      }

      final team = controller.leaderboard[0];

      return Column(
        children: [
          Text(
            'Congratulations!',
            style: context.textTheme.displaySmall
                ?.copyWith(color: context.theme.colorScheme.secondary),
          ),
          const SizedBox(height: 16),
          _buildTeamAvatar(context, color: Colors.redAccent),
          const SizedBox(height: 22),
          Text(
            team.teamName,
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.white),
          ),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'has won this challenge with ',
                  style: context.textTheme.bodyLarge
                      ?.copyWith(color: Colors.white),
                ),
                TextSpan(
                  text: NumberFormat.decimalPattern().format(team.totalSteps),
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: ' steps!',
                  style: context.textTheme.bodyLarge
                      ?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 44),
          _buildClaimRewardsAndViewResultsButton(context),
        ],
      );
    });
  }

  Widget _buildTeamAvatar(
    BuildContext context, {
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 192,
          height: 192,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 4),
            color: Colors.black,
          ),
          child: const Icon(LucideIcons.user, color: Colors.white, size: 120),
        ),
      ],
    );
  }

  Widget _buildClaimRewardsAndViewResultsButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        controller.claimRewardsAndViewResultsOnClick();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: context.theme.colorScheme.primary,
        foregroundColor: context.theme.colorScheme.surface,
        padding: const EdgeInsets.symmetric(horizontal: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        'Claim Rewards & View Results',
        style: context.textTheme.bodyLarge?.copyWith(
          color: context.theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}

class _ChallengeEndedLeaderboard
    extends GetView<ChallengeLeaderboardController> {
  const _ChallengeEndedLeaderboard();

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
                onPressed: () => controller
                    .refreshLeaderboard(controller.challenge.value!.id),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      if (controller.leaderboard.isEmpty) {
        return const Center(child: Text('No leaderboard data available.'));
      }

      final team = controller.leaderboard[0];
      // Check if user progress is not null and user is in the first rank team
      final isUserInFirstRankTeam = controller.userProgress.value != null &&
          controller.leaderboard[0].teamId ==
              (controller.userProgress.value!.teamId);
      return Column(
        children: [
          Text(
            'Player Results',
            style: context.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 24),

          // Top 3 podium
          _buildPodium(context, team.topMemberProgresses),

          // Full leaderboard list
          _buildLeaderboardList(context, team.topMemberProgresses),

          const SizedBox(height: 16),

          // My rank leaderboard
          // Check if user in the first rank team
          if (isUserInFirstRankTeam) ...[
            _buildMyRankLeaderboard(
              context,
              controller.userProgress.value!,
            ),

            const SizedBox(height: 16),

            // Claim prize button
            const _ClaimPrizeButton(),
          ],
        ],
      );
    });
  }

  Widget _buildPodium(
    BuildContext context,
    List<UserChallengeProgressPublicView> members,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // 2nd place
        if (members.length > 1)
          _buildPodiumPlayer(
            context,
            member: members[1],
            place: 2,
            color: Colors.grey.shade400,
            bottomPaddingHeight: 20,
          ),

        // 1st place
        _buildPodiumPlayer(
          context,
          member: members[0],
          place: 1,
          color: Colors.amber.shade600,
          bottomPaddingHeight: members.length > 2 ? 60 : 20,
        ),

        // 3rd place
        if (members.length > 2)
          _buildPodiumPlayer(
            context,
            member: members[2],
            place: 3,
            color: Colors.brown.shade300,
            bottomPaddingHeight: 20,
          ),
      ],
    );
  }

  Widget _buildPodiumPlayer(
    BuildContext context, {
    required UserChallengeProgressPublicView member,
    required int place,
    required Color color,
    required double bottomPaddingHeight,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: .4),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${place == 1 ? '1st' : place == 2 ? '2nd' : '3rd'} Place',
            style: context.textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 3),
            color: Colors.black,
          ),
          child: const Icon(LucideIcons.user, color: Colors.white, size: 40),
        ),
        SizedBox(
          width: 80,
          height: bottomPaddingHeight,
        ),
      ],
    );
  }

  Widget _buildLeaderboardList(
    BuildContext context,
    List<UserChallengeProgressPublicView> members,
  ) {
    final myUserName = controller.userName.value;

    return Column(
      children: List.generate(
        members.length,
        (index) {
          final member = members[index];
          final formattedSteps =
              NumberFormat.decimalPattern().format(member.totalSteps);
          final isCurrentUser = member.user.username == myUserName;
          final rank = index + 1;

          Color backgroundColor;
          Color textColor;
          var borderColor = Colors.transparent;

          if (rank == 1) {
            backgroundColor = Colors.amber.shade600.withValues(alpha: .4);
            textColor = Colors.amber.shade600;
          } else if (rank == 2) {
            backgroundColor = Colors.grey.shade400.withValues(alpha: .4);
            textColor = Colors.grey.shade400;
          } else if (rank == 3) {
            backgroundColor = Colors.brown.shade300.withValues(alpha: .4);
            textColor = Colors.brown.shade300;
          } else if (isCurrentUser) {
            backgroundColor = Colors.black;
            textColor = Colors.white;
            borderColor = context.theme.colorScheme.primary;
          } else {
            backgroundColor = Colors.black;
            textColor = Colors.white;
          }

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 2),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: borderColor,
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 20,
                  child: Text(
                    '$rank',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    member.user.username,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '$formattedSteps Steps',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMyRankLeaderboard(
    BuildContext context,
    MyChallengeProgressSummaryModel userProgress,
  ) {
    final formattedSteps =
        NumberFormat.decimalPattern().format(userProgress.totalSteps);
    final rank = userProgress.rank;

    Color backgroundColor;
    Color textColor;
    var borderColor = Colors.transparent;

    if (rank == 1) {
      backgroundColor = Colors.amber.shade600.withValues(alpha: .4);
      textColor = Colors.amber.shade600;
    } else if (rank == 2) {
      backgroundColor = Colors.grey.shade400.withValues(alpha: .4);
      textColor = Colors.grey.shade400;
    } else if (rank == 3) {
      backgroundColor = Colors.brown.shade300.withValues(alpha: .4);
      textColor = Colors.brown.shade300;
    } else {
      backgroundColor = Colors.black;
      textColor = Colors.white;
      borderColor = context.theme.colorScheme.primary;
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            child: Text(
              '${userProgress.rank}',
              style: context.textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              controller.userName.value,
              style: context.textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            '$formattedSteps Steps',
            style: context.textTheme.bodyMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _ClaimPrizeButton extends GetView<ChallengeLeaderboardController> {
  const _ClaimPrizeButton();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isClaimingRewards.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return SizedBox(
        child: ElevatedButton(
          onPressed: !controller.userProgress.value!.isRewardClaimed
              ? () async {
                  final success = await controller
                      .claimChallengeReward(controller.challenge.value!.id);

                  if (success) {
                    unawaited(
                      Get.dialog(
                        const _ClaimRewardsSuccessDialog(),
                        barrierDismissible: false,
                      ),
                    );
                  }
                }
              : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 64,
            ),
            backgroundColor: context.theme.colorScheme.secondary,
            foregroundColor: context.theme.colorScheme.onSecondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            disabledBackgroundColor: Colors.grey[800],
          ),
          child: !controller.userProgress.value!.isRewardClaimed
              ? Text(
                  'Claim your prize!',
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.theme.colorScheme.onSecondary,
                  ),
                )
              : Text(
                  'Reward Claimed',
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
        ),
      );
    });
  }
}

class _ClaimRewardsSuccessDialog
    extends GetView<ChallengeLeaderboardController> {
  const _ClaimRewardsSuccessDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Challenge Completed!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Text(
              'Congratulations!',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  const TextSpan(
                    text: "You're in the ",
                  ),
                  TextSpan(
                    text:
                        'top ${formatNumber(controller.claimRewardResponse.value?.rankFromPercent, maxDecimal: 2)}% - ${formatNumber(controller.claimRewardResponse.value?.rankToPercent, maxDecimal: 2)}% ',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const TextSpan(
                    text: '.',
                  ),
                ],
              ),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'You have been rewarded with ',
                  ),
                  TextSpan(
                    text:
                        '${controller.claimRewardResponse.value?.rollAmount} Rolls',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                  ),
                ],
              ),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            _buildGoToChallengeGashaponButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildGoToChallengeGashaponButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Close dialog
          Get
            ..back()

            // Navigate to Challenge Gashapon Page
            ..offNamed(
              AppRoutes.CHALLENGE_GASHAPON,
              arguments: {
                'challengeId': controller.challenge.value!.id,
                'challenge': controller.challenge.value,
                'isNavigatedFromChallengeListPage': false,
                'isClaimRewardsAndViewResultsClicked':
                    controller.isClaimRewardsAndViewResultsClicked.value,
              },
            );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: context.theme.colorScheme.primary,
          foregroundColor: context.theme.colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'Go to Gashapon',
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.theme.colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
