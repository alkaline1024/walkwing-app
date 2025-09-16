import 'package:get/get.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeLeaderboardController extends GetxController {
  ChallengeLeaderboardController({
    required ChallengeRepository challengeRepository,
  }) : _challengeRepository = challengeRepository;

  final ChallengeRepository _challengeRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxnString error = RxnString();
  final Rxn<ChallengeModel> challenge = Rxn<ChallengeModel>();

  final RxList<ChallengeLeaderboardModel> leaderboard =
      <ChallengeLeaderboardModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Get challengeId from arguments
    final args = Get.arguments;
    if (args is ChallengeModel) {
      challenge.value = args;
      await loadChallengeLeaderboard(challenge.value!.id);
    } else {
      error.value = 'Challenge not found';
      logger.e('Challenge not found');
    }
  }

  Future<void> loadChallengeLeaderboard(String challengeId) async {
    isLoading.value = true;
    error.value = null;

    try {
      final result =
          await _challengeRepository.getChallengeLeaderboard(challengeId);

      switch (result) {
        case Ok():
          leaderboard.value = result.value;
          logger
              .d('Loaded challenge leaderboard for challengeId: $challengeId');
        case Error():
          error.value = result.error.toString();
          logger.e(
            'Failed to load challenge leaderboard: ${result.error}',
          );
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading challenge leaderboard', error: e);
    } finally {
      isLoading.value = false;
    }
  }
}
