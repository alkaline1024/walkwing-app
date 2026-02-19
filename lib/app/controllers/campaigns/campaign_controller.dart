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

enum CampaignTypeOption {
  missionWalk('mission_walk'),
  tripWalk('trip_walk'),
  cityWalk('city_walk');

  const CampaignTypeOption(this.value);
  final String value;
}

class CampaignController extends GetxController {
  CampaignController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;

  final CampaignRepository _campaignRepository;

  final count = 0.obs;
  final selectedProvince = Rxn<ProvinceOption>();
  final selectedCampaignType = Rxn<CampaignTypeOption>();
  final isLoadingCampaigns = false.obs;
  final campaignsError = RxnString();

  final campaigns = <CampaignModel>[].obs;
  final highlights = <HighlightModel>[].obs;

  void increment() => count.value++;
  void decrement() => count.value--;

  void navigateToCampaignDetail(CampaignModel campaign) {
    Get.toNamed(AppRoutes.CAMPAIGN_DETAIL, arguments: campaign.id);
  }

  final provinceOptions = RxList<ProvinceOption>([]);
  void onSelectProvince(ProvinceOption? option) {
    selectedProvince.value = option;
  }

  void onSelectCampaignType(CampaignTypeOption? type) {
    selectedCampaignType.value = type;
  }

  @override
  void onInit() {
    super.onInit();
    loadProvinceOptions();
    fetchCampaigns();
    fetchCampaignHighlights();

    everAll(
      [selectedProvince, selectedCampaignType],
      (_) {
        fetchCampaigns(
          province: selectedProvince.value,
          type: selectedCampaignType.value?.value,
        );
      },
    );
  }

  Future<void> loadProvinceOptions() async {
    // load province options from JSON
    await ThailandAddressService.load();
    final provinces = ThailandAddressService.getProvinceOptions(
      lang: Get.locale == 'th' ? AddressLang.th : AddressLang.en,
    );
    provinceOptions.assignAll(provinces);
  }

  Future<void> fetchCampaigns({ProvinceOption? province, String? type}) async {
    isLoadingCampaigns.value = true;
    campaignsError.value = null;
    try {
      final result = await _campaignRepository.getCampaigns(
          campaignType: type, province: province?.value);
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

  Future<void> fetchCampaignHighlights() async {
    try {
      final result = await _campaignRepository.getCampaignHighlights();
      switch (result) {
        case Ok():
          highlights.value =
              result.value.map(HighlightModel.fromApiModel).toList();
          logger.d('Loaded ${highlights.length} highlights');
        case Error():
          logger.e('Failed to load highlights: ${result.error}');
          highlights.value = [];
      }
    } catch (e) {
      logger.e('Error loading highlights', error: e);
      highlights.value = [];
    }
  }
}
