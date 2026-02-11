import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart'
    as congrats;
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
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
  final isOpenReward = false.obs;

  final isLoadingMissions = false.obs;
  final missions = <CampaignMissionModel>[].obs;

  final isLoadingCampaignProgress = false.obs;
  final campaignProgress = Rx<UserCampaignProgressModel?>(null);
  final campaignProgressError = Rx<String?>(null);

  final isSubmittingAnswer = false.obs;
  final answer = ''.obs;

  final isClaimingReward = false.obs;

  CampaignMissionModel get currentMission => missions[currentIndex.value];

  int get completedCount => missions.where((m) => m.isCompleted).length;

  double get progress => completedCount / missions.length;

  bool get canClaimReward =>
      campaignProgress.value?.apiModel.hasCompleted ?? false;

  bool get hasClaimedReward =>
      campaignProgress.value?.apiModel.claimedDate != null;

  void next() {
    answer.value = '';
    currentIndex.value = (currentIndex.value + 1) % missions.length;
  }

  void prev() {
    answer.value = '';
    currentIndex.value =
        (currentIndex.value - 1 + missions.length) % missions.length;
  }

  void toggleView() {
    viewMode.value = viewMode.value == MissionViewMode.card
        ? MissionViewMode.list
        : MissionViewMode.card;
  }

  void handleScanQrCode() {
    // Go to QR code scanning page
    Get.toNamed(
      AppRoutes.SCAN_QR_MISSION,
      arguments: currentMission,
      parameters: {
        'campaignId': campaign.id,
        'missionId': currentMission.id,
      },
    )?.then((result) {
      // Reload missions after returning
      if (result == true) loadData();
    });
  }

  Future<void> handleSubmitAnswerQuestion() async {
    if (answer.value.isEmpty) {
      print('Answer is empty');
      Get.snackbar(
        'Answer Required',
        'Please enter an answer before submitting.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    isSubmittingAnswer.value = true;
    try {
      final result = await _campaignRepository.submitAnswerMission(
        campaignId: campaign.id,
        missionId: currentMission.id,
        answer: answer.value,
      );
      switch (result) {
        case Ok():
          await loadData(refresh: true);
          Get.snackbar(
            'Success',
            'Answer submitted successfully!',
            snackPosition: SnackPosition.BOTTOM,
          );
        // Move to next mission
        case Error():
          Get.snackbar(
            'Error',
            'Failed to submit answer: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
      print('Error submitting answer: $e');
    } finally {
      isSubmittingAnswer.value = false;
    }
  }

  void claimCampaignReward() async {
    isClaimingReward.value = true;
    try {
      final result = await _campaignRepository.claimCampaignReward(
        campaignId: campaign.id,
      );
      switch (result) {
        case Ok():
          print('Claimed campaign reward successfully');
          final rewards = result.value;
          reward.value = congrats.Reward(
            gashapons: rewards
                .map(
                  (r) => congrats.GashaponRollReward(
                    machineName: r.gashaponMachine.name.getLocalizedName(),
                    numberOfRolls: r.totalRolls,
                  ),
                )
                .toList(),
          );
          isOpenReward.value = true;
        case Error():
          String errorMessage = exceptionToMessage(result.error);
          // TODO: i18n error messages
          if (errorMessage.contains('Reward already claimed')) {
            errorMessage = 'Reward already claimed.';
          } else if (errorMessage.contains('Campaign not completed yet')) {
            errorMessage = 'Campaign not completed yet.';
          }
          Get.snackbar(
            'Scan Error',
            errorMessage,
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
      print('Error claiming campaign reward: $e');
    } finally {
      isClaimingReward.value = false;
      loadData(refresh: true);
    }
  }

  void openRewardPopup(congrats.Reward reward) {
    this.reward.value = reward;
    isOpenReward.value = true;
  }

  void closeRewardPopup() {
    isOpenReward.value = false;
  }

  void goToGashapons() {
    // Close popup
    closeRewardPopup();
    // Navigate to gashapons page
    Get.toNamed(AppRoutes.GASHAPON_MACHINES);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await _fetchUserCampaignProgress();
    await _fetchCampaignMissions();
  }

  Future<void> loadData({bool refresh = false}) async {
    await _fetchUserCampaignProgress(refresh: refresh);
    await _fetchCampaignMissions(refresh: refresh);
  }

  Future<void> _fetchUserCampaignProgress({bool refresh = false}) async {
    if (!refresh) isLoadingCampaignProgress.value = true;
    try {
      final result = await _campaignRepository.getUserCampaignProgress(
        campaign.apiModel.id,
      );
      switch (result) {
        case Ok():
          final progress = UserCampaignProgressModel.fromApiModel(result.value);
          this.campaignProgress.value = progress;
          if (progress.apiModel.claimedRewards != null)
            this.reward.value = congrats.Reward(
              gashapons: progress.apiModel.claimedRewards!.map((reward) {
                final gashaponReward = congrats.GashaponRollReward(
                  machineName: reward.gashaponMachine.name.getLocalizedName(),
                  numberOfRolls: reward.totalRolls,
                  remainingRolls: reward.remainingRolls,
                );
                return gashaponReward;
              }).toList(),
            );
        case Error():
          if (result.error
              .toString()
              .contains('User has not joined this campaign')) {
            campaignProgress.value = null;
            campaignProgressError.value = null;
            print('User has not joined this campaign');
            Get.key.currentState?.pop();
            return;
          }
          campaignProgressError.value = result.error.toString();
      }
    } catch (e) {
      print('Error fetching user campaign progress: $e');
    } finally {
      isLoadingCampaignProgress.value = false;
    }
  }

  Future<void> _fetchCampaignMissions({bool refresh = false}) async {
    if (!refresh) isLoadingMissions.value = true;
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
