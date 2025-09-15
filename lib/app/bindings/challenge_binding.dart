import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_controller.dart';
import 'package:walkwing/app/controllers/challenge_leaderboard_controller.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class ChallengeBinding extends Bindings {
  @override
  void dependencies() {
    // Register repository
    Get
      ..lazyPut<ChallengeRepository>(
        () => ChallengeRepository(apiClient: Get.find<ApiClient>()),
      )

      // Register controllers
      ..lazyPut<ChallengeController>(
        () => ChallengeController(repository: Get.find<ChallengeRepository>()),
      )
      ..lazyPut<ChallengeLeaderboardController>(
        () => ChallengeLeaderboardController(
          challengeRepository: Get.find<ChallengeRepository>(),
        ),
      );
  }
}
