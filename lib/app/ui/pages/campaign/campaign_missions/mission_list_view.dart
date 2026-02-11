import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/data/models/qr_location_model.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_detail_page.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/ui/widgets/buttons/mission_button.dart';
import 'package:walkwing/app/ui/widgets/campaigns/mission_badge.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:walkwing/l10n/l10n.dart';

class MissionListView extends StatelessWidget {
  final CampaignMissionsController controller;

  const MissionListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: controller.missions.length,
      itemBuilder: (_, i) {
        final m = controller.missions[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _MissionListItem(
            key: ValueKey(m.id),
            campaign: controller.campaign,
            mission: m,
            index: i,
            isDark: Theme.of(context).brightness == Brightness.dark,
            onTapAction: m.isCompleted
                ? null
                : () {
                    if (m.missionType == CampaignMissionType.scanQrCode) {
                      controller.handleScanQrCode();
                    } else if (m.missionType == CampaignMissionType.question) {
                      Get.toNamed(
                        AppRoutes.QUESTION_MISSION,
                        arguments: m,
                        parameters: {
                          'campaignId': controller.campaign.id,
                          'missionId': m.id,
                        },
                      )?.then((_) {
                        // Reload missions after returning
                        controller.loadData();
                      });
                      // controller.handleSubmitAnswerQuestion();
                    }
                  },
          ),
        );
      },
    );
  }
}

class _MissionListItem extends StatelessWidget {
  const _MissionListItem({
    required this.campaign,
    required this.mission,
    required this.index,
    required this.isDark,
    this.onTapAction,
    super.key,
  });

  final CampaignModel campaign;
  final CampaignMissionModel mission;
  final int index;
  final bool isDark;
  final VoidCallback? onTapAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    // ===== Card colors =====
    final Color bgColor;
    final Color borderColor;
    final Color shadowColor;

    if (mission.isCompleted) {
      bgColor = const Color(0xFF111827).withGreen(50); // gray-900
      borderColor = primary.withAlpha(200); // primary
      shadowColor = primary; // primary with opacity
    } else if (isDark) {
      bgColor = const Color(0xFF111827); // gray-900
      borderColor = const Color.fromARGB(255, 109, 113, 119); // gray-700
      shadowColor = Colors.black;
    } else {
      bgColor = Colors.white;
      borderColor = const Color(0xFFE5E7EB); // gray-200
      shadowColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: shadowColor.withValues(alpha: 0.5),
              blurRadius: 24,
              offset: const Offset(0, 6),
            )
          ]),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MissionIndexBadge(
              mission: mission,
              index: index,
              isDark: isDark,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _MissionContent(
                campaign: campaign,
                mission: mission,
                isDark: isDark,
                onTapAction: onTapAction,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MissionIndexBadge extends StatelessWidget {
  final CampaignMissionModel mission;
  final int index;
  final bool isDark;

  const _MissionIndexBadge({
    required this.mission,
    required this.index,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    Color bg;
    Color fg;

    if (mission.isCompleted) {
      bg = primary;
      fg = Colors.black;
    } else if (mission.missionType == CampaignMissionType.scanQrCode) {
      bg = AppColors.missionScan.withOpacity(0.2);
      fg = AppColors.missionScanLight;
    } else {
      bg = AppColors.missionQuestion.withOpacity(0.2);
      fg = AppColors.missionQuestionLight;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: mission.isCompleted
          ? const Icon(Icons.check, size: 18)
          : Text(
              '${index + 1}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                fontFamily: 'Inter',
                color: fg,
              ),
            ),
    );
  }
}

class _MissionContent extends StatelessWidget {
  const _MissionContent({
    required this.campaign,
    required this.mission,
    required this.isDark,
    this.onTapAction,
  });

  final CampaignModel campaign;
  final CampaignMissionModel mission;
  final bool isDark;
  final VoidCallback? onTapAction;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ===== Title + badges =====
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              mission.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (mission.isCompleted)
              MissionBadge(
                text: context.l10n.missionCompletedLabel,
                bg: primary.withOpacity(0.2),
                fg: primary,
              ),
            if (!mission.isCompleted &&
                (mission.isRequired ||
                    campaign.completeCondition ==
                        CampaignPublicViewWithMetaCompleteCondition
                            .allMissions))
              MissionBadge(
                text: context.l10n.missionRequiredLabel,
                bg: AppColors.missionRequired.withOpacity(0.2),
                fg: AppColors.missionRequired,
              ),
          ],
        ),

        const SizedBox(height: 8),

        // ===== Description =====
        Text(
          mission.description.getLocalizedName(),
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),

        // TODO: mission location
        // ===== Location =====
        // if (mission.location != null) ...[
        //   const SizedBox(height: 12),
        //   Row(
        //     children: [
        //       Icon(Icons.location_pin, size: 16, color: primary),
        //       const SizedBox(width: 4),
        //       Expanded(
        //         child: Text(
        //           mission.location!.name,
        //           style: TextStyle(
        //             fontSize: 14,
        //             color: isDark ? Colors.grey[400] : Colors.grey[600],
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ],

        if (mission.qrLocation?.location != null) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(LucideIcons.mapPin, size: 16, color: primary),
              const SizedBox(width: 8),
              Text(
                mission.qrLocation!.location.address ?? context.l10n.unknownLocation,
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ],

        const SizedBox(height: 12),

        // ===== Action Button =====
        SizedBox(
          width: double.infinity,
          child: MissionButton(
            type: mission.missionType,
            onPressed: onTapAction,
            completed: mission.isCompleted,
            height: 48,
          ),
        ),
      ],
    );
  }
}
