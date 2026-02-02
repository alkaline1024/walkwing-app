import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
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

  final isLoadingMissions = false.obs;
  final missions = <CampaignMissionModel>[].obs;

  final isLoadingCampaignProgress = false.obs;
  final campaignProgress = Rx<UserCampaignProgressModel?>(null);
  final campaignProgressError = Rx<String?>(null);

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

  void handleScanQrCode() {
    // Go to QR code scanning page
    Get.toNamed(AppRoutes.SCAN_QR_MISSION, arguments: currentMission);
  }

  void handleSubmitAnswerQuestion() {
    // Go to question answering page
    print('Navigate to question answering page');
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await _fetchUserCampaignProgress();
    await _fetchCampaignMissions();
  }

  Future<void> loadData() async {
    await _fetchUserCampaignProgress();
    await _fetchCampaignMissions();
  }

  Future<void> _fetchUserCampaignProgress() async {
    isLoadingCampaignProgress.value = true;
    try {
      final result = await _campaignRepository.getUserCampaignProgress(
        campaign.apiModel.id,
      );
      switch (result) {
        case Ok():
          this.campaignProgress.value =
              UserCampaignProgressModel.fromApiModel(result.value);
        case Error():
          campaignProgressError.value = result.error.toString();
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
