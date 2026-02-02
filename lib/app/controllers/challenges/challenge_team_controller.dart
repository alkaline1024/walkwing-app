import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenges/challenge_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeTeamController extends GetxController {
  ChallengeTeamController({
    required ChallengeRepository challengeRepository,
    required ChallengeController challengeController,
  })  : _challengeRepository = challengeRepository,
        _challengeControlelr = challengeController;

  final ChallengeRepository _challengeRepository;
  final ChallengeController _challengeControlelr;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isJoining = false.obs;
  final RxString selectedTeamId = ''.obs;
  final RxnString error = RxnString();

  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();

  final RxList<ChallengeTeamModel> teams = <ChallengeTeamModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Get challengeId from arguments
    final args = Get.arguments;
    if (args is ChallengeWithJoinedTeamModel) {
      challenge.value = args;

      if (challenge.value != null) {
        await loadChallengeTeams(challenge.value!.id);
      }
    } else {
      error.value = 'Challenge not found';
      logger.e('Challenge not found');
    }
  }

  Future<void> loadChallengeTeams(String challengeId) async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;

    try {
      final result = await _challengeRepository.getChallengeTeams(challengeId);

      switch (result) {
        case Ok():
          teams.value = result.value;
          logger.d(
            'Loaded ${teams.length} teams for challengeId: $challengeId',
          );
        case Error():
          error.value = result.error.toString();
          logger.e(
            'Failed to load teams for challengeId $challengeId: ${result.error}',
          );
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading challenge teams', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> joinTeam({
    required String challengeId,
    required String teamId,
  }) async {
    // Validate team selection
    if (teamId.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a team to join',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    // Prevent multiple simultaneous join attempts
    if (isJoining.value) return;

    isJoining.value = true;

    try {
      final result = await _challengeRepository.joinChallengeTeam(
        challengeId: challengeId,
        teamId: teamId,
      );

      switch (result) {
        case Ok():
          logger
              .d('Successfully joined team $teamId in challenge $challengeId');

          isJoining.value = false;
          Get.back(result: true, closeOverlays: true);
          Get.snackbar(
            'Joined Team',
            'Successfully joined the team',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.primary,
            colorText: Get.theme.colorScheme.onPrimary,
          );

          // Update challenge user progress in ChallengeController after joining team
          // To prevent user progress not found errors in leaderboard page
          await _challengeControlelr.updateUserChallengeProgress(challengeId);

        case Error():
          logger.e(
            'Failed to join team $teamId in challenge $challengeId: ${result.error}',
          );

          isJoining.value = false;
          Get.snackbar(
            'Error',
            'Failed to join the team: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error joining challenge team', error: e);

      isJoining.value = false;
      Get.snackbar(
        'Error',
        'Failed to join the team: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  void selectTeam(String teamId) {
    if (selectedTeamId.value == teamId) {
      // Deselect if already selected
      selectedTeamId.value = '';
      return;
    }
    selectedTeamId.value = teamId;
  }

  bool isTeamSelected(String teamId) {
    return selectedTeamId.value == teamId;
  }
}
