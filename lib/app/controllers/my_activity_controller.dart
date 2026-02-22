import 'package:get/get.dart';
import 'package:walkwing/app/data/models/activity_model.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/activity_repository.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

enum ActivityTab {
  activeUpcoming,
  history,
}

class MyActivityController extends GetxController {
  MyActivityController({
    required ActivityRepository activityRepository,
    required CampaignRepository campaignRepository,
    required ChallengeRepository challengeRepository,
  })  : _activityRepository = activityRepository,
        _campaignRepository = campaignRepository,
        _challengeRepository = challengeRepository;

  final ActivityRepository _activityRepository;
  final CampaignRepository _campaignRepository;
  final ChallengeRepository _challengeRepository;

  final isLoadingActivities = false.obs;
  final activitiesError = RxnString();
  final activities = <ActivityModel>[].obs;
  final activeTab = Rxn<ActivityTab>(ActivityTab.activeUpcoming);

  goToActivityDetails(ActivityModel activity) {
    if (activity.type == ActivityType.campaign) {
      Get.toNamed(
        AppRoutes.CAMPAIGN_DETAIL,
        arguments: activity.id,
      );
    } else if (activity.type == ActivityType.challenge) {
      Get.toNamed(
        AppRoutes.CHALLENGE_DETAIL,
        arguments: activity.id,
      );
    } else {
      logger.w('Unknown activity type: ${activity.type}');
    }
  }

  final loadingStartActivityId = RxnString();
  Future handleStart(ActivityModel activity) async {
    if (activity.type == ActivityType.campaign) {
      await goToCampaignMissions(activity);
    } else if (activity.type == ActivityType.challenge) {
      await goToChallenge(activity);
    } else {
      logger.w('Trying to start unknown activity type: ${activity.type}');
    }
  }

  Future goToCampaignMissions(ActivityModel activity) async {
    if (activity.type != ActivityType.campaign) {
      logger.w('Trying to go to campaign missions for non-campaign activity');
      return;
    }
    loadingStartActivityId.value = activity.id;
    final result = await _campaignRepository.getCampaignById(activity.id);
    loadingStartActivityId.value = null;
    switch (result) {
      case Ok():
        final campaign = result.value;
        Get.toNamed(
          AppRoutes.CAMPAIGN_MISSIONS,
          arguments: CampaignModel(
            apiModel: campaign,
            imageUrl: ApiUrlHelper.getCampaignImageUrl(campaign.id),
          ),
        );
      case Error():
        Get.snackbar('Error', 'Failed to retrieve campaign details');
        logger.e(
            'Failed to retrieve campaign details for activity ID: ${activity.id}, error: ${result.error}');
        return;
    }
  }

  Future goToChallenge(ActivityModel activity) async {
    if (activity.type != ActivityType.challenge) {
      logger.w('Trying to go to challenge details for non-challenge activity');
      return;
    }
    final isEnded = activity.endedDate.isBefore(DateTime.now());
    if (isEnded) {
      Get.toNamed(
        AppRoutes.CHALLENGE_LEADERBOARD,
        arguments: {
          'challengeId': activity.id,
          'isNavigatedFromChallengeListPage': true,
          'isClaimRewardsAndViewResultsClicked': false,
        },
      );
    } else {
      Get.toNamed(
        AppRoutes.CHALLENGE_DETAIL,
        arguments: {
          'challengeId': activity.id,
          'isNavigatedFromChallengeListPage': true,
          'isClaimRewardsAndViewResultsClicked': false,
        },
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchMyActivities();

    // Automatically refresh campaigns when the active tab changes
    everAll(
      [activeTab],
      (_) {
        fetchMyActivities();
      },
    );
  }

  Future<void> fetchMyActivities() async {
    isLoadingActivities.value = true;
    activitiesError.value = null;
    try {
      final result = await _activityRepository.getMyActivities();
      switch (result) {
        case Ok():
          activities.value =
              result.value.map(ActivityModel.fromApiModel).toList();
          logger.d('Loaded ${activities.length} activities');
        case Error():
          logger.e('Failed to load activities: ${result.error}');
          activitiesError.value = result.error.toString();
      }
    } catch (e) {
      logger.e('Error loading activities', error: e);
      activitiesError.value = 'Failed to load activities';
    } finally {
      isLoadingActivities.value = false;
    }
  }
}
