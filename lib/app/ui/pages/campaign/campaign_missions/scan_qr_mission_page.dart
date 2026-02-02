import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/controllers/campaigns/scan_qr_mission_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_card_stack.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_list_view.dart';
import 'package:walkwing/app/ui/widgets/app_header.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

class ScanQrMissionPage extends GetView<ScanQrMissionController> {
  const ScanQrMissionPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: Stack(
          children: [
            RefreshIndicator(
              onRefresh: () => controller.loadData(),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      AppHeader(
                        title: "Scan QR Code",
                        description: controller.mission.value.name,
                      ),
                      const SizedBox(height: 24),
                      Text("Hello")
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
