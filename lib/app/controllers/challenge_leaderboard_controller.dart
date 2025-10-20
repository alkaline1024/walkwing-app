import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_detail_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeLeaderboardController extends GetxController {
  ChallengeLeaderboardController({
    required ChallengeRepository challengeRepository,
    required ChallengeDetailController challengeController,
  })  : _challengeRepository = challengeRepository,
        _challengeController = challengeController;

  final ChallengeRepository _challengeRepository;

  final ChallengeDetailController _challengeController;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isChallengeLoading = false.obs;
  final RxnString error = RxnString();
  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();
  final Rxn<UserChallengeProgressModel> userProgress =
      Rxn<UserChallengeProgressModel>();

  final RxList<ChallengeLeaderboardModel> leaderboard =
      <ChallengeLeaderboardModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Schedule initial data load after build phase
    Future.microtask(_loadInitialData);
  }

  Future<void> _loadInitialData() async {
    // Get challenge from arguments
    final args = Get.arguments;
    if (args is String) {
      final challengeId = args;

      await _initialLeaderboardAndUserProgress(challengeId);
    } else {
      error.value = 'Challenge ID not found';
      logger.e('Challenge ID not found');
    }
  }

  Future<void> _initialLeaderboardAndUserProgress(String challengeId) async {
    isLoading.value = true;

    try {
      await Future.wait([
        _refreshChallengeAndLoadLeaderboard(challengeId),
        if (challenge.value!.isJoined) _loadUserProgress(challengeId),
      ]);
    } catch (e) {
      error.value = e.toString();
      logger.e(
        'Error during initial leaderboard and user progress load',
        error: e,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadChallengeLeaderboard(String challengeId) async {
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
      logger.e('Error loading challenge leaderboard', error: e);
    }
  }

  Future<void> _loadUserProgress(String challengeId) async {
    try {
      final result =
          await _challengeRepository.getUserChallengeProgress(challengeId);

      switch (result) {
        case Ok():
          userProgress.value = result.value;
          logger.d('Loaded user progress for challengeId: $challengeId');
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load user progress: ${result.error}');
      }
    } catch (e) {
      logger.e('Error loading user progress', error: e);
    }
  }

  Future<void> _refreshChallengeAndLoadLeaderboard(String challengeId) async {
    try {
      isChallengeLoading.value = true;

      final refreshedChallenge =
          await _challengeController.loadChallengeById(challengeId);

      isChallengeLoading.value = false;

      if (refreshedChallenge != null) {
        challenge.value = refreshedChallenge;
        await _loadChallengeLeaderboard(challengeId);
      } else {
        error.value = 'Challenge not found during refresh';
        logger.e('Challenge not found during refresh');
      }
    } catch (e) {
      isChallengeLoading.value = false;
      logger.e('Error refreshing challenge and loading leaderboard', error: e);
    }
  }

  Future<void> refreshLeaderboard(String challengeId) async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;

    try {
      await Future.wait([
        _refreshChallengeAndLoadLeaderboard(challengeId),
        if (challenge.value!.isJoined) _loadUserProgress(challenge.value!.id),
      ]);
    } catch (e) {
      error.value = e.toString();
      logger.e(
        'Error during refreshing leaderboard',
        error: e,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
