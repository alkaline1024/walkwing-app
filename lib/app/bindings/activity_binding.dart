import 'package:get/get.dart';
import 'package:walkwing/app/controllers/my_activity_controller.dart';
import 'package:walkwing/app/data/repositories/activity_repository.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class ActivityBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<ActivityRepository>(
        () => ActivityRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<CampaignRepository>(
        () => CampaignRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<ChallengeRepository>(
        () => ChallengeRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<MyActivityController>(
        () => MyActivityController(
            activityRepository: Get.find<ActivityRepository>(),
            campaignRepository: Get.find<CampaignRepository>(),
            challengeRepository: Get.find<ChallengeRepository>()),
      );
  }
}
