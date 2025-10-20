import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/controllers/challenge_leaderboard_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenge_nav_bar.dart';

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
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: _buildLeaderboardDetails(
                            context,
                            controller.challenge.value!,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ChallengeBottomNavBar(
                  challenge: controller.challenge.value!,
                  currentIndex: 2,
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

      return Column(
        children: [
          // Team avatars and names
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTeamAvatar(
                context,
                color: Colors.cyanAccent,
                teamName: teams[0].teamName,
              ),
              const Icon(Icons.sports_kabaddi, color: Colors.white, size: 32),
              _buildTeamAvatar(
                context,
                color: Colors.redAccent,
                teamName: teams[1].teamName,
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Team total steps
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTeamSteps(context, teams[0].totalSteps),
              const SizedBox(width: 32),
              _buildTeamSteps(context, teams[1].totalSteps),
            ],
          ),

          // If user has joined the challenge, show user progress and team progress bar
          if (isJoinedChallenge) ...[
            const SizedBox(height: 16),
            // Linear progress bar for team steps
            _buildTeamStepsProgressBar(
              teamOneSteps: teams[0].totalSteps,
              teamTwoSteps: teams[1].totalSteps,
            ),
            const SizedBox(height: 10),
            _buildUserStepsProgress(
              context,
              rank:
                  0, // TODO: Implement user rank (Wait for Backend to Implement user rank on UserProgress data in Backend)
              username: controller.userProgress.value?.username ?? 'You',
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
                  members: teams[0].topMemberProgresses,
                  highlightColor: Colors.amber,
                  isJoinedChallenge: isJoinedChallenge,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildMembersList(
                  context,
                  members: teams[1].topMemberProgresses,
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
          child: const Icon(Icons.person, color: Colors.white, size: 40),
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
