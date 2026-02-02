import 'package:get/get.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/utils/result.dart';

class ScanQrMissionController extends GetxController {
  ScanQrMissionController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;
  final CampaignRepository _campaignRepository;

  final mission = (Get.arguments as CampaignMissionModel).obs;
  final String campaignId = Get.parameters['campaignId'] ?? '';
  final String missionId = Get.parameters['missionId'] ?? '';
  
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
    isLoadingMission.value = true;
    try {
      final result = await _campaignRepository.getCampaignMissionById(
          campaignId, missionId);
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
}
