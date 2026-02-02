import 'package:get/get.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeController extends GetxController {
  ChallengeController({required ChallengeRepository repository})
      : _challengeRepository = repository;

  final ChallengeRepository _challengeRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isAcceptTermssAndConditions = false.obs;
  final RxnString error = RxnString();

  final RxList<ChallengeModel> challenges = <ChallengeModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await loadChallenges();
  }

  Future<void> loadChallenges() async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;

    try {
      final result = await _challengeRepository.getChallenges();

      switch (result) {
        case Ok():
          challenges.value = result.value;
          logger.d('Loaded ${challenges.length} challenges');
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load challenges: ${result.error}');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading challenges', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<ChallengeWithJoinedTeamModel?> loadChallengeById(
    String id,
  ) async {
    try {
      final result = await _challengeRepository.getChallengeById(id);

      switch (result) {
        case Ok():
          return result.value;
        case Error():
          logger.e('Failed to load challenge by id $id: ${result.error}');
          return null;
      }
    } catch (e) {
      logger.e('Error loading challenge by id $id', error: e);
      return null;
    }
  }

  Future<MyChallengeProgressSummaryModel?> loadUserProgress(
    String challengeId,
  ) async {
    try {
      final result =
          await _challengeRepository.getUserChallengeProgress(challengeId);

      switch (result) {
        case Ok():
          logger.d('Loaded user progress for challengeId: $challengeId');
          return result.value;
        case Error():
          logger.e('Failed to load user progress: ${result.error}');
          return null;
      }
    } catch (e) {
      logger.e('Error loading user progress', error: e);
      return null;
    }
  }

  Future<void> updateUserChallengeProgress(String challengeId) async {
    try {
      logger
          .t('Updating user challenge progress for challengeId: $challengeId');
      final result =
          await _challengeRepository.updateUserChallengeProgress(challengeId);

      switch (result) {
        case Ok():
          logger.d(
            'Successfully updated user challenge progress for challengeId: $challengeId',
          );
        case Error():
          logger.e('Failed to update user challenge progress: ${result.error}');
      }
    } catch (e) {
      logger.e('Error updating user challenge progress', error: e);
    }
  }

  Future<void> navigateToChallengeDetail(ChallengeModel challenge) async {
    // ignore: unawaited_futures
    Get.toNamed(
      AppRoutes.CHALLENGE_DETAIL,
      arguments: {
        'challengeId': challenge.id,
        'isNavigatedFromChallengeListPage': true,
        'isClaimRewardsAndViewResultsClicked': false,
      },
    );
  }

  Future<void> navigateToChallengeLeaderboard(ChallengeModel challenge) async {
    // ignore: unawaited_futures
    Get.toNamed(
      AppRoutes.CHALLENGE_LEADERBOARD,
      arguments: {
        'challengeId': challenge.id,
        'isNavigatedFromChallengeListPage': true,
        'isClaimRewardsAndViewResultsClicked': false,
      },
    );
  }

  void toggleAcceptTermsAndConditions() {
    isAcceptTermssAndConditions.value = !isAcceptTermssAndConditions.value;
  }
}
