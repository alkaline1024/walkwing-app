import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/result.dart';

class CampaignDetailController extends GetxController {
  CampaignDetailController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;
  final CampaignRepository _campaignRepository;

  final campaignId = Get.arguments as String;
  final campaign = Rx<CampaignModel?>(null);

  final isLoadingCampaignDetail = false.obs;
  final isLoadingCampaignProgress = false.obs;
  final isLoadingMissions = false.obs;
  final missions = <CampaignMissionModel>[].obs;

  final isJoiningFreeCampaign = false.obs;
  final campaignProgress = Rx<UserCampaignProgressModel?>(null);

  void gotoCampaignMissions() async {
    Get.toNamed(AppRoutes.CAMPAIGN_MISSIONS, arguments: campaign.value);
  }

  void onJoinSuccess() {
    loadData();
    // After successfully joining the campaign, check if it's active and navigate to missions
    if (DateFormatter.isBetween(
      DateTime.now(),
      campaign.value!.campaignStartedDate,
      campaign.value!.campaignEndedDate,
    )) {
      gotoCampaignMissions();
    }
  }

  Future<void> handleJoinFreeCampaign() async {
    isJoiningFreeCampaign.value = true;
    try {
      final result = await _campaignRepository.joinFreeCampaign(campaignId);
      switch (result) {
        case Ok():
          // If join is successful, check if campaign is active and navigate to missions
          onJoinSuccess();
        case Error():
          // Handle error if needed
          if (result.error
              .toString()
              .contains('User has already joined this campaign')) {
            // User already joined, navigate to missions
            return onJoinSuccess();
          }
          Get.snackbar(
            'Error',
            'Failed to join campaign: ${result.error}',
          );
          return;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to join campaign: ${e.toString()}',
      );
    } finally {
      isJoiningFreeCampaign.value = false;
    }
  }

  void handleBuyTicket() {
    Get.toNamed(AppRoutes.CAMPAIGN_TICKETS, arguments: campaign.value);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await loadData();
  }

  Future<void> loadData() async {
    _fetchCampaign();
    _fetchCampaignMissions();
    _fetchUserCampaignProgress();
  }

  Future<void> _fetchCampaign() async {
    isLoadingCampaignDetail.value = true;
    try {
      final result = await _campaignRepository.getCampaignById(
        campaignId,
      );
      switch (result) {
        case Ok():
          campaign.value = CampaignModel.fromApiModel(result.value);
        case Error():
          // Handle error if needed
          break;
      }
    } finally {
      isLoadingCampaignDetail.value = false;
    }
  }

  Future<void> _fetchUserCampaignProgress() async {
    isLoadingCampaignProgress.value = true;
    try {
      final result = await _campaignRepository.getUserCampaignProgress(
        campaignId,
      );
      switch (result) {
        case Ok():
          campaignProgress.value =
              UserCampaignProgressModel.fromApiModel(result.value);
        case Error():
          // Handle error if needed
          break;
      }
    } catch (e) {
      print('Error fetching user campaign progress: $e');
    } finally {
      isLoadingCampaignProgress.value = false;
    }
  }

  Future<void> _fetchCampaignMissions() async {
    isLoadingMissions.value = true;
    try {
      final result = await _campaignRepository.getCampaignMissions(
        campaignId,
      );
      switch (result) {
        case Ok():
          missions.value =
              result.value.map(CampaignMissionModel.fromApiModel).toList();
        case Error():
          // Handle error if needed
          break;
      }
    } finally {
      isLoadingMissions.value = false;
    }
  }
}
