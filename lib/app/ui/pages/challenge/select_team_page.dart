import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/challenges/challenge_team_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';

class SelectTeamPage extends GetView<ChallengeTeamController> {
  const SelectTeamPage({super.key});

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

          return Stack(
            children: [
              RefreshIndicator(
                onRefresh: () async => {
                  await controller
                      .loadChallengeTeams(controller.challenge.value!.id),
                },
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: _buildTeamList(context),
                      ),
                    ),
                    _buildConfirmBar(
                      context,
                      challengeId: controller.challenge.value!.id,
                      teamId: controller.selectedTeamId.value,
                    ),
                  ],
                ),
              ),

              // Joining overlay
              if (controller.isJoining.value)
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

  Widget _buildTeamList(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Please Select Team', style: context.textTheme.titleLarge),
          const SizedBox(height: 16),
          _TeamList(challengeId: controller.challenge.value!.id),
        ],
      ),
    );
  }

  Widget _buildConfirmBar(
    BuildContext context, {
    required String challengeId,
    required String teamId,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                controller.joinTeam(
                  challengeId: challengeId,
                  teamId: teamId,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.theme.colorScheme.primary,
                foregroundColor: context.theme.colorScheme.surface,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                'Confirm',
                style: context.textTheme.titleLarge
                    ?.copyWith(color: context.theme.colorScheme.onPrimary),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Get.back(result: false, closeOverlays: true);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white),
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                'Cancel',
                style:
                    context.textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _TeamList extends GetView<ChallengeTeamController> {
  const _TeamList({required this.challengeId});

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
                onPressed: () => controller.loadChallengeTeams(challengeId),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      if (controller.teams.isEmpty) {
        return const Center(
          child: Text(
            'No teams available',
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.teams.length,
        itemBuilder: (context, index) {
          final team = controller.teams[index];

          return GestureDetector(
            onTap: () {
              controller.selectTeam(team.id);
            },
            child: Container(
              width: double.infinity,
              height: 48,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  _buildImagePlaceholder(),
                  const SizedBox(width: 8),
                  Text(team.name, style: context.textTheme.bodyLarge),
                  const Spacer(),
                  _CheckBox(teamId: team.id),
                ],
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
        ),
      ),
      child: const Icon(LucideIcons.user),
    );
  }
}

class _CheckBox extends GetView<ChallengeTeamController> {
  const _CheckBox({
    required this.teamId,
  });

  final String teamId;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: controller.isTeamSelected(teamId)
                ? context.theme.colorScheme.primary
                : Colors.transparent,
            border: Border.all(
              color: controller.isTeamSelected(teamId)
                  ? context.theme.colorScheme.primary
                  : context.theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: controller.isTeamSelected(teamId)
              ? Icon(
                  LucideIcons.check,
                  size: 14,
                  color: context.theme.colorScheme.onPrimary,
                )
              : null,
        );
      },
    );
  }
}
