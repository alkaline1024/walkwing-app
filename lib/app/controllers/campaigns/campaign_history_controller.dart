import 'package:get/get.dart';
import 'package:intl/locale.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/highlight_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/data/services/thailand_address_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

enum Tab {
  ongoing,
  completed,
}

class CampaignHistoryController extends GetxController {
  CampaignHistoryController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;

  final CampaignRepository _campaignRepository;

  final isLoadingCampaigns = false.obs;
  final campaignsError = RxnString();
  final campaigns = <CampaignModel>[].obs;
  final activeTab = Rxn<Tab>();

  @override
  void onInit() {
    super.onInit();
    fetchCampaigns();

    // Automatically refresh campaigns when the active tab changes
    everAll(
      [activeTab],
      (_) {
        fetchCampaigns();
      },
    );
  }

  Future<void> fetchCampaigns() async {
    isLoadingCampaigns.value = true;
    campaignsError.value = null;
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
          campaignsError.value = result.error.toString();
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
