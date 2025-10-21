import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeDetailController extends GetxController {
  ChallengeDetailController(
      {required ChallengeRepository repository,
      required ChallengeController challengeController})
      : _challengeRepository = repository,
        _challengeController = challengeController;

  final ChallengeRepository _challengeRepository;

  final ChallengeController _challengeController;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isNavigatedFromChallengeListPage = false.obs;
  final RxBool isClaimRewardsAndViewResultsClicked = false.obs;
  final RxnString error = RxnString();

  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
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
      await loadChallengeById(challengeId);

      // If user has joined the challenge, update user challenge progress
      if (challenge.value!.isJoined &&
          !challenge.value!.isEnded &&
          !challenge.value!.isUpcoming) {
        await _challengeController.updateUserChallengeProgress(challengeId);
      }
    } else {
      error.value = 'No arguments found';
      logger.e('No arguments found');
    }
  }

  Future<ChallengeWithJoinedTeamModel?> loadChallengeById(String id) async {
    isLoading.value = true;
    error.value = null;

    try {
      final result = await _challengeRepository.getChallengeById(id);

      switch (result) {
        case Ok():
          challenge.value = result.value;
          return result.value;
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load challenge by id $id: ${result.error}');
          return null;
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading challenge by id $id', error: e);
      return null;
    } finally {
      isLoading.value = false;
      isNavigatedFromChallengeListPage.value = false;
    }
  }

  Future<void> refreshChallengeDetail(String id) async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;

    try {
      await loadChallengeById(id);
    } catch (e) {
      error.value = e.toString();
      logger.e('Error refreshing challenge Detail', error: e);
    } finally {
      isLoading.value = false;
    }
  }
}
