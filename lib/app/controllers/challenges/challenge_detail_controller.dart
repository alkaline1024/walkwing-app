import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenges/challenge_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/utils/logger.dart';

class ChallengeDetailController extends GetxController {
  ChallengeDetailController({required ChallengeController challengeController})
      : _challengeController = challengeController;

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

      // If user has joined the challenge and challenge is ongoing, update user challenge progress on load
      if (challenge.value != null && challenge.value!.isJoined && challenge.value!.isOngoing) {
        await _challengeController.updateUserChallengeProgress(challengeId);
      }
    } else {
      error.value = 'No arguments found';
      logger.e('No arguments found');
    }
  }

  Future<void> loadChallengeById(String id) async {
    isLoading.value = true;
    error.value = null;

    try {
      final result = await _challengeController.loadChallengeById(id);

      if (result != null) {
        challenge.value = result;
      } else {
        error.value = 'Failed to load challenge with id $id';
        logger.e('Failed to load challenge with id $id');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading challenge by id $id', error: e);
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
