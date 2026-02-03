import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/controllers/campaigns/scan_qr_mission_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/qr_location_model.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_card_stack.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/mission_list_view.dart';
import 'package:walkwing/app/ui/widgets/app_header.dart';
import 'package:walkwing/app/ui/widgets/buttons/primary_button.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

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
                    title: "Scan QR Code",
                    description: controller.mission.value.name,
                  ),
                  const SizedBox(height: 24),
                  AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: QRView(
                        key: controller.qrKey,
                        cameraFacing: CameraFacing.back,
                        overlay: QrScannerOverlayShape(
                          borderColor: Theme.of(context).colorScheme.primary,
                          borderRadius: 10,
                          borderLength: 30,
                          borderWidth: 10,
                          cutOutSize: MediaQuery.of(context).size.width * 0.85,
                        ),
                        onPermissionSet: (ctrl, p) {
                          if (!p) {
                            Get.snackbar(
                              'Camera Permission',
                              'Camera permission is required to scan QR codes.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          }
                        },
                        onQRViewCreated: (qrController) {
                          controller.onQRViewCreated(qrController);
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Position QR Code in Frame',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    controller.mission.value.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).textTheme.bodySmall!.color,
                    ),
                  ),
                  if (controller.mission.value.locationAddress != null) ...[
                    SizedBox(height: 8),
                    Text(
                      controller.mission.value.locationAddress!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                  SizedBox(height: 24),
                  Obx(() {
                    final scanning = controller.isScanning.value;
                    return PrimaryButton(
                      label: scanning ? 'Stop Scanning' : 'Start Scanning',
                      icon: LucideIcons.camera,
                      onTap: () async {
                        if (scanning) {
                          await controller.stopScan();
                        } else {
                          await controller.startScan();
                        }
                      },
                    );
                  }),
                  Obx(() {
                    if (controller.locationPermissionGranted.value == true) {
                      return SizedBox.shrink();
                    }
                    return Column(
                      children: [
                        SizedBox(height: 24),
                        Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withAlpha(25),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text('Location Permission Required',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          Theme.of(context).colorScheme.error)),
                              Text(
                                'Location permission is required to verify QR code scans.',
                                style: TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                              ),
                              SizedBox(height: 8),
                              ElevatedButton(
                                onPressed: () {
                                  controller.requestLocationPermission();
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(LucideIcons.mapPin),
                                    SizedBox(width: 8),
                                    Text('Grant Location Permission'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
