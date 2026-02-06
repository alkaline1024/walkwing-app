import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_type_label.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/ui/widgets/campaigns/mission_badge.dart';

class CampaignDetailPage extends GetView<CampaignDetailController> {
  const CampaignDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final campaign = controller.campaign;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                RefreshIndicator(
                  onRefresh: () async {
                    await controller.loadData();
                  },
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 140),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _header(context),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Obx(() {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _infoGrid(context),
                                const SizedBox(height: 24),
                                _description(context),
                                if (controller.campaign.value.campaignType ==
                                    CampaignType.cityWalk)
                                  _walkingRoute(context),
                                _missionsPreview(context, controller.missions),
                                _rewards(context),
                                _organizer(context),
                              ],
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
                _bottomCTA(context),
              ],
            ),
          ),
          BottomNavBar(currentIndex: 1)
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    final campaign = controller.campaign;
    return Stack(
      children: [
        Image.network(
          campaign.value.imageUrl,
          width: double.infinity,
          height: 260,
          fit: BoxFit.cover,
        ),
        Container(
          height: 260,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black87, Colors.transparent],
            ),
          ),
        ),
        Positioned(
          top: 40,
          left: 16,
          child: GestureDetector(
            onTap: Get.back,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chevron_left, color: Colors.white),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CampaignTypeLabel(type: campaign.value.campaignType),
              const SizedBox(height: 8),
              Text(
                campaign.value.name.getLocalizedName(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoGrid(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final campaign = controller.campaign;

    Widget card(IconData icon, String label, String value) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey.shade900 : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(label, style: const TextStyle(fontSize: 12)),
              ],
            ),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      );
    }

    return Column(
      spacing: 8,
      children: [
        card(
          Icons.calendar_today,
          'Registration Date',
          '${DateFormatter.formatLocalizedDate(campaign.value.registrationStartedDate)} - ${DateFormatter.formatLocalizedDate(campaign.value.registrationEndedDate)}',
        ),
        card(
          Icons.calendar_today,
          'Campaign Date',
          '${DateFormatter.formatLocalizedDate(campaign.value.campaignStartedDate)} - ${DateFormatter.formatLocalizedDate(campaign.value.campaignEndedDate)}',
        ),
        card(
          Icons.place,
          'Location',
          campaign.value.location.address!,
        ),
        Row(
          spacing: 8,
          children: [
            if (campaign.value.apiModel.participantsCount != null)
              Expanded(
                child: card(
                  Icons.people,
                  'Participants',
                  (campaign.value.apiModel.maximumParticipants <= 0)
                      ? '${campaign.value.apiModel.participantsCount}'
                      : '${campaign.value.apiModel.participantsCount}/${campaign.value.apiModel.maximumParticipants}',
                ),
              ),
            Expanded(
              child: card(
                Icons.card_giftcard,
                'Rewards',
                '${campaign.value.apiModel.campaignRewards?.fold<int>(0, (s, r) => s + r.gashaponMachineRolls)} Rolls',
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _description(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final campaign = controller.campaign;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About This Activity',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          campaign.value.description.getLocalizedName(),
          style: TextStyle(
            fontSize: 14,
            height: 1.6,
            color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _walkingRoute(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final campaign = controller.campaign;
    final missions = controller.missions;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const Text(
          'Walking Route',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.blue.withOpacity(0.08) : Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  isDark ? Colors.blue.withOpacity(0.3) : Colors.blue.shade200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.navigation,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Follow this path for the best experience',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Complete missions along the route to unlock rewards',
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1652543539411-7b3330d155b7?auto=format&fit=crop&w=1200&q=80',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${missions.length} Stops',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _missionsPreview(
      BuildContext context, List<CampaignMissionModel> missions) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Text(
          'Missions (${missions.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...missions.asMap().entries.map((entry) {
          final mission = entry.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey.shade900 : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              spacing: 12,
              children: [
                CircleAvatar(
                  radius: 14,
                  child: Text('${entry.key + 1}'),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Flexible(
                            child: Text(
                              mission.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          if (mission.isRequired ||
                              controller.campaign.value.apiModel
                                      .completeCondition ==
                                  CampaignPublicViewWithMetaCompleteCondition
                                      .allMissions)
                            MissionBadge(
                              text: 'Required',
                              bg: AppColors.missionRequired.withOpacity(0.2),
                              fg: AppColors.missionRequired,
                            ),
                        ],
                      ),
                      Text(
                        mission.description.getLocalizedName(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: mission.missionType == CampaignMissionType.scanQrCode
                        ? AppColors.missionScan.withOpacity(0.2)
                        : AppColors.missionQuestion.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    mission.missionType == CampaignMissionType.scanQrCode
                        ? 'QR'
                        : 'Q&A',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Inter',
                      color:
                          mission.missionType == CampaignMissionType.scanQrCode
                              ? AppColors.missionScanLight
                              : AppColors.missionQuestionLight,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _rewards(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final campaign = controller.campaign;
    final rewards = campaign.value.apiModel.campaignRewards ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Text(
          'Rewards',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...rewards.map((reward) {
          return Container(
            margin: EdgeInsets.only(bottom: 8),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00FF9D),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.card_giftcard,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reward.gashaponMachine.name.getLocalizedName(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${reward.gashaponMachineRolls} ${reward.gashaponMachineRolls > 1 ? 'Rolls' : 'Roll'}',
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? Colors.grey.shade400
                              : Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFF00FF9D),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _organizer(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Organized by',
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'WalkWing Team',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _bottomCTA(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final campaign = controller.campaign;
    final startingPrice = campaign.value.startingPrice;
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.black : Colors.white,
          boxShadow: const [BoxShadow(blurRadius: 8)],
        ),
        child: SafeArea(
          top: false,
          child: startingPrice != null
              ? Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Starting from', style: TextStyle(fontSize: 12)),
                          Text(
                            '฿$startingPrice',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Expanded(
                    //   child: Padding(
                    //     padding: const EdgeInsets.only(right: 8),
                    //     child: ElevatedButton(
                    //       onPressed: controller.handleJoinCampaign,
                    //       style: ElevatedButton.styleFrom(
                    //         backgroundColor:
                    //             Theme.of(context).colorScheme.primary,
                    //         padding: const EdgeInsets.symmetric(vertical: 16),
                    //       ),
                    //       child: Text(
                    //         'Join Now (Test)',
                    //         style: TextStyle(
                    //             color: Theme.of(context).colorScheme.onPrimary),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: controller.handleBuyTicket,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          'Buy Ticket',
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary),
                        ),
                      ),
                    ),
                  ],
                )
              : Obx(
                  () => ElevatedButton(
                    onPressed: () {
                      if (controller.isJoiningFreeCampaign.value) return;
                      if (controller.campaignProgress.value != null) {
                        // User already joined, navigate to missions
                        return controller.gotoCampaignMissions();
                      }
                      controller.handleJoinFreeCampaign();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: controller.isJoiningFreeCampaign.value
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          )
                        : Text(
                            'Join Now - FREE',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                  ),
                ),
        ),
      ),
    );
  }
}
