import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenges/challenge_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_detail_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_gashapon_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_leaderboard_controller.dart';
import 'package:walkwing/app/controllers/challenges/challenge_team_controller.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/data/repositories/gashapon_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class ChallengeBinding extends Bindings {
  @override
  void dependencies() {
    // Register repositories
    Get
      ..lazyPut<ChallengeRepository>(
        () => ChallengeRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<GashaponRepository>(
        () => GashaponRepository(apiClient: Get.find<ApiClient>()),
      )

      // Register controllers
      ..lazyPut<ChallengeController>(
        () => ChallengeController(repository: Get.find<ChallengeRepository>()),
      )
      ..lazyPut<ChallengeDetailController>(
        () => ChallengeDetailController(
          challengeController: Get.find<ChallengeController>(),
        ),
      )
      ..lazyPut<ChallengeLeaderboardController>(
        () => ChallengeLeaderboardController(
          challengeRepository: Get.find<ChallengeRepository>(),
          userRepository: Get.find<UserRepository>(),
          challengeController: Get.find<ChallengeController>(),
        ),
      )
      ..lazyPut<ChallengeGashaponController>(
        () => ChallengeGashaponController(
          challengeRepository: Get.find<ChallengeRepository>(),
          gashaponRepository: Get.find<GashaponRepository>(),
          challengeController: Get.find<ChallengeController>(),
        ),
      )
      ..lazyPut<ChallengeTeamController>(
        () => ChallengeTeamController(
          challengeRepository: Get.find<ChallengeRepository>(),
          challengeController: Get.find<ChallengeController>(),
        ),
      );
  }
}
