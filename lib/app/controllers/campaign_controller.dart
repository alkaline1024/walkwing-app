import 'package:get/get.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class CampaignController extends GetxController {
  CampaignController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;

  final CampaignRepository _campaignRepository;

  final count = 0.obs;
  final selectedProvince = ''.obs;
  final selectedCampaignType = Rxn<ActivityType>();
  final isLoadingCampaigns = false.obs;

  final campaigns = <CampaignModel>[].obs;
  final highlights = <HighlightPublicView>[].obs;

  void increment() => count.value++;
  void decrement() => count.value--;

  void navigateToCampaignDetail(CampaignModel campaign) {
    Get.toNamed(AppRoutes.CAMPAIGN_DETAIL, arguments: campaign);
  }

  void onSelectProvince(String province) {
    selectedProvince.value = province;
  }

  void onSelectCampaignType(ActivityType? type) {
    selectedCampaignType.value = type;
  }

  @override
  void onInit() {
    super.onInit();
    _fetchCampaigns();
  }

  Future<void> _fetchCampaigns() async {
    isLoadingCampaigns.value = true;
    try {
      final result = await _campaignRepository.getCampaigns();
      switch (result) {
        case Ok():
          campaigns.value = result.value
              .map(
                (v) => CampaignModel.withImageUrl(
                  v,
                  ApiUrlHelper.getCampaignImageUrl(v.id),
                ),
              )
              .toList();
          logger.d('Loaded ${campaigns.length} campaigns');
        case Error():
          logger.e('Failed to load campaigns: ${result.error}');
          campaigns.value = [];
      }
    } catch (e) {
      logger.e('Error loading campaigns', error: e);
      campaigns.value = [];
    } finally {
      isLoadingCampaigns.value = false;
    }
  }
}
