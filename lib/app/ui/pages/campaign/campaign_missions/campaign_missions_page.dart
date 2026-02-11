import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_card_stack.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_list_view.dart';
import 'package:walkwing/app/ui/widgets/app_header.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/l10n.dart';

class CampaignMissionsPage extends GetView<CampaignMissionsController> {
  const CampaignMissionsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final campaign = controller.campaign;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return Stack(children: [
                RefreshIndicator(
                  onRefresh: () => controller.loadData(),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          AppHeader(
                            title: campaign.name.getLocalizedName(),
                            description: l10n.missionsCompleted(
                                controller.completedCount,
                                controller.missions.length),
                            rightWidget: IconButton(
                              icon: Icon(
                                controller.viewMode.value ==
                                        MissionViewMode.card
                                    ? LucideIcons.list
                                    : LucideIcons.galleryHorizontal,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              onPressed: () => controller.toggleView(),
                            ),
                            titleCrossAlign: CrossAxisAlignment.center,
                            decoration: const BoxDecoration(),
                            padding: EdgeInsets.zero,
                          ),
                          const SizedBox(height: 24),
                          Expanded(
                            child: controller.viewMode.value ==
                                    MissionViewMode.card
                                ? MissionCardStack(controller: controller)
                                : MissionListView(controller: controller),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (controller.canClaimReward && !controller.hasClaimedReward)
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: SafeArea(
                      child: ClaimRewardButton(
                        enabled: true,
                        loading: controller.isClaimingReward.value,
                        onTap: () {
                          controller.claimCampaignReward();
                        },
                      ),
                    ),
                  ),
                if (controller.hasClaimedReward)
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: SafeArea(
                      child: ViewRewardButton(
                        onTap: () {
                          controller.isOpenReward.value = true;
                        },
                      ),
                    ),
                  ),
                if (controller.reward.value != null)
                  CongratulationsRewardPopup(
                    reward: controller.reward.value,
                    isOpen: controller.isOpenReward.value,
                    onClose: controller.closeRewardPopup,
                    onGoToGashapons: controller.goToGashapons,
                  ),
              ]);
            }),
          ),
          BottomNavBar(currentIndex: 1)
        ],
      ),
    );
  }
}

class ClaimRewardButton extends StatelessWidget {
  final bool enabled;
  final bool loading;
  final VoidCallback? onTap;

  const ClaimRewardButton({
    super.key,
    this.enabled = true,
    this.loading = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final canTap = enabled && !loading && onTap != null;

    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF00FF9D),
            Color(0xFF00E08B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 28,
            offset: const Offset(0, 14),
            color: const Color(0xFF00FF9D).withOpacity(0.35),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: canTap ? onTap : null,
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // label
              AnimatedOpacity(
                duration: const Duration(milliseconds: 120),
                opacity: loading ? 0 : 1,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.gift, size: 18, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      context.l10n.claimMyRewards,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ],
                ),
              ),

              // loading spinner
              AnimatedOpacity(
                duration: const Duration(milliseconds: 120),
                opacity: loading ? 1 : 0,
                child: const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                  ),
                ),
              ),

              // disabled overlay
              if (!canTap)
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                      child: Container(
                        color: Colors.black.withOpacity(0.12),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class ViewRewardButton extends StatelessWidget {
  final VoidCallback? onTap;

  const ViewRewardButton({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF00FF9D),
            Color(0xFF00E08B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 28,
            offset: const Offset(0, 14),
            color: const Color(0xFF00FF9D).withOpacity(0.35),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.gift, size: 18, color: Colors.black),
              SizedBox(width: 10),
              Text(
                l10n.viewMyRewards,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
