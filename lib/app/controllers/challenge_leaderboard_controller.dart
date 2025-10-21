import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_detail_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeLeaderboardController extends GetxController {
  ChallengeLeaderboardController({
    required ChallengeRepository challengeRepository,
    required UserRepository userRepository,
    required ChallengeDetailController challengeDetailController,
  })  : _challengeRepository = challengeRepository,
        _userRepository = userRepository,
        _challengeDetailController = challengeDetailController;

  final ChallengeRepository _challengeRepository;
  final UserRepository _userRepository;

  final ChallengeDetailController _challengeDetailController;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isNavigatedFromChallengeListPage = false.obs;
  final RxBool isClaimRewardsAndViewResultsClicked = false.obs;
  final RxnString error = RxnString();
  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();
  final Rxn<MyChallengeProgressSummaryModel> userProgress =
      Rxn<MyChallengeProgressSummaryModel>();

  final RxList<ChallengeLeaderboardModel> leaderboard =
      <ChallengeLeaderboardModel>[].obs;

  final RxString userName = 'You'.obs;

  @override
  void onInit() {
    super.onInit();
    // Schedule initial data load after build phase
    Future.microtask(_loadInitialData);
  }

  Future<void> _loadInitialData() async {
    userName.value = _userRepository.getUserName();

    // Get challenge, challenge id from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      // Get navigation flags
      isNavigatedFromChallengeListPage.value =
          args['isNavigatedFromChallengeListPage'] as bool;

      // Get claim rewards flag
      isClaimRewardsAndViewResultsClicked.value =
          args['isClaimRewardsAndViewResultsClicked'] as bool;

      // Get challenge object
      if (args['challenge'] != null) {
        challenge.value = args['challenge'] as ChallengeWithJoinedTeamModel;
      }

      // Get challenge id and load challenge
      final challengeId = args['challengeId'] as String;
      await _initialLeaderboardAndUserProgress(challengeId);
    } else {
      error.value = 'No arguments found';
      logger.e('No arguments found');
    }
  }

  Future<void> _initialLeaderboardAndUserProgress(String challengeId) async {
    isLoading.value = true;

    try {
      await _refreshChallengeAndLoadLeaderboard(challengeId);
      if (challenge.value!.isJoined) await _loadUserProgress(challengeId);
    } catch (e) {
      error.value = e.toString();
      logger.e(
        'Error during initial leaderboard and user progress load',
        error: e,
      );
    } finally {
      isLoading.value = false;
      isNavigatedFromChallengeListPage.value = false;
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
      final refreshedChallenge =
          await _challengeDetailController.loadChallengeById(challengeId);

      if (refreshedChallenge != null) {
        challenge.value = refreshedChallenge;
        await _loadChallengeLeaderboard(challengeId);
      } else {
        error.value = 'Challenge not found during refresh';
        logger.e('Challenge not found during refresh');
      }
    } catch (e) {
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

  void claimRewardsAndViewResultsOnClick() {
    isClaimRewardsAndViewResultsClicked.value = true;
  }

  ChallengeLeaderboardModel? getFirstRankTeam() {
    if (leaderboard.isEmpty) return null;

    return leaderboard.reduce(
      (current, next) => next.totalSteps > current.totalSteps ? next : current,
    );
  }
}
