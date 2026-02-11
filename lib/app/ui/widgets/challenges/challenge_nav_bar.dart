import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/challenges/challenge_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_detail_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_gashapon_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_leaderboard_controller.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_gashapon_roll_confirm_modal.dart';
import 'package:walkwing/app/ui/widgets/challenges/challenge_gashapon_roll_success_modal.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

class ChallengeBottomNavBar extends StatelessWidget {
  const ChallengeBottomNavBar({
    required this.challenge,
    required this.isClaimRewardsAndViewResultsClicked,
    super.key,
    this.currentIndex = 0,
    this.onTap,
    this.availableRolls = '0',
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;
  final ChallengeWithJoinedTeamModel challenge;
  final String availableRolls;
  final bool isClaimRewardsAndViewResultsClicked;

  void routeTo(String route) {
    if (Get.currentRoute == route) return;
    if (route == AppRoutes.HOME) {
      Get.offAllNamed(route);
    } else {
      Get.offNamed(
        route,
        arguments: {
          'challengeId': challenge.id,
          'challenge': challenge,
          'isNavigatedFromChallengeListPage': false,
          'isClaimRewardsAndViewResultsClicked':
              isClaimRewardsAndViewResultsClicked,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavBarItem(
                icon: LucideIcons.house,
                label: 'Home',
                active: currentIndex == 0,
                onTap: () => routeTo(AppRoutes.HOME),
              ),
              _NavBarItem(
                icon: LucideIcons.info,
                label: 'Detail',
                active: currentIndex == 1,
                onTap: () => routeTo(AppRoutes.CHALLENGE_DETAIL),
              ),
              _NavBarItem(
                icon: LucideIcons.chartNoAxesColumn,
                label: 'Leaderboard',
                active: currentIndex == 2,
                onTap: () => routeTo(AppRoutes.CHALLENGE_LEADERBOARD),
              ),
              _NavBarItem(
                icon: LucideIcons.ticket,
                label: 'Gashapons',
                active: currentIndex == 3,
                onTap: () => routeTo(AppRoutes.CHALLENGE_GASHAPON),
              ),
            ],
          ),
          if (!challenge.isEnded) ...[
            const SizedBox(height: 12),
            if (challenge.isJoined && currentIndex == 3)
              _AvailableRollsText(availableRolls: availableRolls),
            const SizedBox(height: 8),
            _BottomButton(
              currentIndex: currentIndex,
              challenge: challenge,
              availableRolls: availableRolls,
            ),
          ],
        ],
      ),
    );
  }
}

class _AvailableRollsText extends StatelessWidget {
  const _AvailableRollsText({
    required this.availableRolls,
  });

  final String availableRolls;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Available Rolls: ',
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: context.theme.colorScheme.onSurface,
            ),
          ),
          TextSpan(
            text: availableRolls,
            style: context.theme.textTheme.bodyLarge?.copyWith(
              color: availableRolls == 'Unknown'
                  ? context.theme.colorScheme.secondary
                  : context.theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: active ? theme.colorScheme.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: active ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: active ? theme.colorScheme.primary : theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomButton extends StatelessWidget {
  const _BottomButton({
    required this.currentIndex,
    required this.challenge,
    required this.availableRolls,
  });

  final int currentIndex;
  final ChallengeWithJoinedTeamModel challenge;
  final String availableRolls;

  @override
  Widget build(BuildContext context) {
    final availableRollsInt = int.tryParse(availableRolls) ?? 0;

    return SizedBox(
      width: double.infinity,
      child: !challenge.isJoined
          ? _buildJoinButton(context, challenge)
          : currentIndex != 3
              ? _buildGetInviteLinkButton(context)
              : _RollButton(
                  context: context,
                  availableRolls: availableRollsInt,
                  challenge: challenge,
                ),
    );
  }

  Widget _buildJoinButton(
    BuildContext context,
    ChallengeWithJoinedTeamModel challenge,
  ) {
    return ElevatedButton(
      onPressed: challenge.isEnded
          ? null
          : () {
              Get.dialog<bool>(const _TermsConditionsDialog())
                  .then((accepted) async {
                if (accepted != null && accepted == true) {
                  // User accepted the terms and conditions
                  // Navigate to Select Team Page
                  final result = await Get.toNamed(
                    AppRoutes.SELECT_TEAM,
                    arguments: challenge,
                  );

                  // Refresh current page
                  if (result == true) {
                    switch (currentIndex) {
                      case 1:
                        final challengeController =
                            Get.find<ChallengeDetailController>();
                        await challengeController
                            .refreshChallengeDetail(challenge.id);
                      case 2:
                        final challengeLeaderboardController =
                            Get.find<ChallengeLeaderboardController>();
                        await challengeLeaderboardController
                            .refreshLeaderboard(challenge.id);
                      case 3:
                        final challengeGashaponController =
                            Get.find<ChallengeGashaponController>();
                        await challengeGashaponController
                            .refreshGashapon(challenge.id);
                    }
                  }
                }
              });
            },
      style: ElevatedButton.styleFrom(
        backgroundColor: context.theme.colorScheme.primary,
        foregroundColor: context.theme.colorScheme.surface,
        padding: const EdgeInsets.symmetric(
          vertical: 6,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        'Join',
        style: context.theme.textTheme.titleLarge?.copyWith(
          color: context.theme.colorScheme.onPrimary,
        ),
      ),
    );
  }

  Widget _buildGetInviteLinkButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // TODO (dev): Handle get invite link action
        Get.snackbar(
          'Work in Progress',
          'Get Invite Link feature is work in progress',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: context.theme.colorScheme.primary,
        foregroundColor: context.theme.colorScheme.surface,
        padding: const EdgeInsets.symmetric(
          vertical: 6,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        'Get Invite Link',
        style: context.theme.textTheme.titleLarge?.copyWith(
          color: context.theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}

class _RollButton extends GetView<ChallengeGashaponController> {
  const _RollButton({
    required this.context,
    required this.availableRolls,
    required this.challenge,
  });

  final BuildContext context;
  final int availableRolls;
  final ChallengeWithJoinedTeamModel challenge;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (controller.isRolling.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ElevatedButton(
          onPressed: (availableRolls > 0)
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
                              onGoToBackpack: () =>
                                  Get.offAllNamed(AppRoutes.BACKPACK),
                              onUseNow: () => Get.back<
                                  void>(), // TODO(dev): Implement use now
                              onGoBack: () => Get.back<void>(),
                              goBackTitle: 'Back to Gashapon',
                            ),
                          );
                          // Refresh gashapon data
                          await controller.refreshGashapon(challenge.id);
                        }
                      },
                      onCancel: () async {
                        Get.back(result: false);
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
        );
      },
    );
  }
}

class _TermsConditionsDialog extends GetView<ChallengeController> {
  const _TermsConditionsDialog();

  @override
  Widget build(BuildContext context) {
    // Reset the acceptance state when the dialog is built
    controller.isAcceptTermssAndConditions.value = false;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Terms & Conditions',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              'Welcome! Before you continue, please review and accept our Terms & Conditions:\n\n'
              '- By using this app, you agree to comply with our terms and policies.\n'
              '- We may collect basic information to improve your experience. Please review our Privacy Policy for details.\n'
              '- You must not misuse the app or attempt to access it in unauthorized ways.\n'
              '- Violation of these terms may result in suspension or termination of your account.\n\n'
              'Please read the full Terms & Conditions for more details. By tapping "Accept", you agree to these terms.',
              style: context.theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            const _CheckBox(),
            const SizedBox(height: 16),
            const _ContinueButton(),
            const SizedBox(height: 4),
            _buildCancelButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          Get.back(result: false);
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'Back',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
        ),
      ),
    );
  }
}

class _CheckBox extends GetView<ChallengeController> {
  const _CheckBox();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => controller.toggleAcceptTermsAndConditions(),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: controller.isAcceptTermssAndConditions.value
                    ? context.theme.colorScheme.primary
                    : Colors.transparent,
                border: Border.all(
                  color: controller.isAcceptTermssAndConditions.value
                      ? context.theme.colorScheme.primary
                      : context.theme.colorScheme.onSurface
                          .withValues(alpha: 0.3),
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: controller.isAcceptTermssAndConditions.value
                  ? const Icon(
                      LucideIcons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'Accept Terms & Condition',
            style: context.theme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class _ContinueButton extends GetView<ChallengeController> {
  const _ContinueButton();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: controller.isAcceptTermssAndConditions.value
              ? () {
                  Get.back(result: true);
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: context.theme.colorScheme.primary,
            foregroundColor: context.theme.colorScheme.onPrimary,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Continue',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
          ),
        ),
      ),
    );
  }
}
