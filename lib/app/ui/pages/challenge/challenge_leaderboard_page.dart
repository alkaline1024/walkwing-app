import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/controllers/challenge_leaderboard_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/challenge_nav_bar.dart';

class ChallengeLeaderboardPage extends GetView<ChallengeLeaderboardController> {
  const ChallengeLeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Challenges',
      child: controller.challenge.value == null
          // If challenge is null (should not happend), show error message
          ? const Center(
              child: Text(
                'Challenge not found',
                style: TextStyle(color: Colors.white),
              ),
            )
          : RefreshIndicator(
              onRefresh: () async => {await controller.refreshLeaderboard()},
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
            ),
    );
  }

  Widget _buildLeaderboardDetails(
    BuildContext context,
    ChallengeModel challenge,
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
          _LeaderBoard(challengeId: challenge.id),
        ],
      ),
    );
  }
}

class _LeaderBoard extends GetView<ChallengeLeaderboardController> {
  const _LeaderBoard({required this.challengeId});

  final String challengeId;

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
                    controller.loadChallengeLeaderboard(challengeId),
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
        return const Center(child: Text('Leaderboard requires two teams.'));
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
                teamName: teams[0].team.name,
              ),
              const Icon(Icons.sports_kabaddi, color: Colors.white, size: 32),
              _buildTeamAvatar(
                context,
                color: Colors.redAccent,
                teamName: teams[1].team.name,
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
          const SizedBox(height: 8),
          // Members list
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildMembersList(
                  members: teams[0].memberProgresses,
                  highlightColor: Colors.amber,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildMembersList(
                  members: teams[1].memberProgresses,
                  highlightColor: Colors.amber,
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

  Widget _buildMembersList({
    required List<LeaderboardMemberProgressModel> members,
    required Color highlightColor,
  }) {
    return Column(
      spacing: 4,
      children: List.generate(members.length, (index) {
        final member = members[index];
        final formattedTotalSteps =
            NumberFormat.decimalPattern().format(member.totalSteps);

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: highlightColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${index + 1} ${member.user.username}',
                  style: const TextStyle(color: Colors.white),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: highlightColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  formattedTotalSteps,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
