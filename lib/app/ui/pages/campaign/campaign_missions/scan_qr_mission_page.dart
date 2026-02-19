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
import 'package:walkwing/l10n/l10n.dart';

class ScanQrMissionPage extends GetView<ScanQrMissionController> {
  const ScanQrMissionPage({super.key});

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
                    title: context.l10n.scanQrCode,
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
                      child: Stack(
                        children: [
                          QRView(
                            key: controller.qrKey,
                            cameraFacing: CameraFacing.back,
                            overlay: QrScannerOverlayShape(
                              borderColor:
                                  Theme.of(context).colorScheme.primary,
                              borderRadius: 10,
                              borderLength: 30,
                              borderWidth: 10,
                              cutOutSize:
                                  MediaQuery.of(context).size.width * 0.85,
                            ),
                            onPermissionSet: (ctrl, p) {
                              if (!p) {
                                Get.snackbar(
                                  context.l10n.cameraPermission,
                                  context.l10n.cameraPermissionDescription,
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              }
                            },
                            onQRViewCreated: (qrController) {
                              controller.onQRViewCreated(qrController);
                            },
                          ),
                          // Camera placeholder
                          Obx(() {
                            if (controller.isScanning.value) {
                              return SizedBox.shrink();
                            }
                            return Container(
                              height: double.infinity,
                              width: double.infinity,
                              color: Colors.grey[900],
                              child: Icon(LucideIcons.camera, size: 64),
                            );
                          }),
                          // Loading overlay
                          Obx(() {
                            if (controller.isSubmitting.value == false) {
                              return SizedBox.shrink();
                            }
                            return Container(
                              height: double.infinity,
                              width: double.infinity,
                              color: Colors.black.withOpacity(0.5),
                              child: Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Obx(() {
                    if (controller.submissionError.value == null) {
                      return SizedBox.shrink();
                    }
                    return Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .error
                            .withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        controller.submissionError.value!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }),
                  Text(
                    context.l10n.positionQRCodeInFrame,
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
                    if (controller.locationPermissionGranted.value != true) {
                      return SizedBox.shrink();
                    }
                    final scanning = controller.isScanning.value;
                    return PrimaryButton(
                      label: scanning
                          ? context.l10n.stopScanning
                          : context.l10n.startScanning,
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
                              Text(context.l10n.locationPermissionRequired,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          Theme.of(context).colorScheme.error)),
                              Text(
                                context.l10n.locationPermissionDescription,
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
                                    Text(context.l10n.grantLocationPermission),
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
