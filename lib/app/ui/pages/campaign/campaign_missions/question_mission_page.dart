import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/controllers/campaigns/question_mission_controller.dart';
import 'package:walkwing/app/controllers/campaigns/scan_qr_mission_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/qr_location_model.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_card_stack.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_list_view.dart';
import 'package:walkwing/app/ui/widgets/app_header.dart';
import 'package:walkwing/app/ui/widgets/buttons/primary_button.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/l10n.dart';

class QuestionMissionPage extends GetView<QuestionMissionController> {
  const QuestionMissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => controller.loadData(),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  AppHeader(
                    title: context.l10n.questionMission,
                    description: controller.mission.value.name,
                  ),
                  const SizedBox(height: 24),
                  Obx(() {
                    if (controller.isLoadingMission.value) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (controller.missionError.value != null) {
                      return Center(
                        child: Text(
                          '${context.l10n.error}: ${controller.missionError.value}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.mission.value.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          controller.mission.value.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(18)),
                            ),
                            labelText: context.l10n.yourAnswer,
                          ),
                          onChanged: (value) {
                            controller.answer.value = value;
                          },
                        ),
                        const SizedBox(height: 24),
                        PrimaryButton(
                          label: context.l10n.submitAnswer,
                          disabled: controller.answer.value.isEmpty,
                          loading: controller.isSubmitting.value,
                          onTap: () async {
                            if (controller.isSubmitting.value) return;
                            await controller
                                .onSubmitAnswer(controller.answer.value);
                          },
                        ),
                      ],
                    );
                  })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
