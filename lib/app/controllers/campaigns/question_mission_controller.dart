import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/data/services/location_service.dart';
import 'package:walkwing/app/utils/result.dart';

class QuestionMissionController extends GetxController {
  QuestionMissionController({required CampaignRepository campaignRepository})
      : _campaignRepository = campaignRepository;

  final CampaignRepository _campaignRepository;

  final mission = (Get.arguments as CampaignMissionModel).obs;
  final String campaignId = Get.parameters['campaignId'] ?? '';
  final String missionId = Get.parameters['missionId'] ?? '';

  final answer = ''.obs;
  final isSubmitting = false.obs;
  final isLoadingMission = false.obs;
  final missionError = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    await _fetchMission();
  }

  Future<void> _fetchMission() async {
    print(Get.parameters);
    isLoadingMission.value = true;
    try {
      final result = await _campaignRepository.getCampaignMissionById(
        campaignId,
        missionId,
      );
      switch (result) {
        case Ok():
          this.mission.value = CampaignMissionModel.fromApiModel(result.value);
        case Error():
          missionError.value = result.error.toString();
      }
    } catch (e) {
      print('Error fetching mission: $e');
    } finally {
      isLoadingMission.value = false;
    }
  }

  Future<void> onSubmitAnswer(String answer) async {
    try {
      isSubmitting.value = true;
      final result = await _campaignRepository.submitAnswerMission(
        campaignId: campaignId,
        missionId: missionId,
        answer: answer,
      );
      print('Submit answer result: $result');
      switch (result) {
        case Ok():
          // ออกจากหน้าสแกนหลังสแกนสำเร็จ
          Get.back(result: true);
          Get.snackbar(
            'Success',
            'Successfully submitted your answer!',
            snackPosition: SnackPosition.BOTTOM,
          );
        case Error():
          Get.snackbar(
            'Submit Error',
            result.error.toString(),
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } catch (e) {
      print('Submit handler error: $e');
      Get.snackbar(
        'Submit Error',
        'An unexpected error occurred while submitting your answer.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}
