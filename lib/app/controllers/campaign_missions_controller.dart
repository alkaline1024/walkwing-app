import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_detail_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart'
    as congrats;
import 'package:walkwing/app/utils/result.dart';

class CampaignMissionsController extends GetxController {
  CampaignMissionsController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;
  final CampaignRepository _campaignRepository;

  final CampaignModel campaign = Get.arguments as CampaignModel;

  final currentIndex = 0.obs;
  final viewMode = MissionViewMode.card.obs;
  final Rx<congrats.Reward?> reward = Rx<congrats.Reward?>(null);

  final RxBool isLoadingMissions = false.obs;
  final RxList<CampaignMissionModel> missions = <CampaignMissionModel>[].obs;

  CampaignMissionModel get currentMission => missions[currentIndex.value];

  int get completedCount => missions.where((m) => m.isCompleted).length;

  double get progress => completedCount / missions.length;

  void next() {
    currentIndex.value = (currentIndex.value + 1) % missions.length;
  }

  void prev() {
    currentIndex.value =
        (currentIndex.value - 1 + missions.length) % missions.length;
  }

  void toggleView() {
    viewMode.value = viewMode.value == MissionViewMode.card
        ? MissionViewMode.list
        : MissionViewMode.card;
  }

  void claimCampaignReward() {
    // Simulate claiming reward
    reward.value = congrats.Reward(
        wwCoins: 100,
        carbonCoins: 50,
        badgeTitle: 'Champion',
        badgeSubtitle: 'Completed all missions');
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

enum MissionViewMode { card, list }
