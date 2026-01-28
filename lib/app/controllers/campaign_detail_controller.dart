import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/result.dart';

class CampaignDetailController extends GetxController {
  CampaignDetailController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;
  final CampaignRepository _campaignRepository;

  final CampaignModel campaign = Get.arguments as CampaignModel;

  final RxBool isLoadingMissions = false.obs;
  final RxList<CampaignMissionModel> missions = <CampaignMissionModel>[].obs;

  void handleJoinCampaign() {
    Get.toNamed(AppRoutes.CAMPAIGN_MISSIONS, arguments: campaign);
  }

  void handleBuyTicket() {
    Get.toNamed(AppRoutes.CAMPAIGN_TICKETS, arguments: campaign);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await _fetchCampaignMissions();
  }

  Future<void> _fetchCampaignMissions() async {
    isLoadingMissions.value = true;
    try {
      final result = await _campaignRepository.getCampaignMissions(
        campaign.id,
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
