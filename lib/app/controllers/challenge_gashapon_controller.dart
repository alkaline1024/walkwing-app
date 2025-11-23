import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_controller.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/data/repositories/gashapon_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeGashaponController extends GetxController {
  ChallengeGashaponController({
    required ChallengeRepository challengeRepository,
    required GashaponRepository gashaponRepository,
    required ChallengeController challengeController,
  })  : _challengeRepository = challengeRepository,
        _gashaponRepository = gashaponRepository,
        _challengeController = challengeController;

  final ChallengeRepository _challengeRepository;
  final GashaponRepository _gashaponRepository;

  final ChallengeController _challengeController;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isClaimRewardsAndViewResultsClicked = false.obs;
  final RxBool isRolling = false.obs;
  final RxInt availableRolls = 0.obs;
  final RxnString error = RxnString();
  final RxnString gashaponRewardError = RxnString();
  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();

  final Rxn<GashaponMachineModel> gashaponMachine = Rxn<GashaponMachineModel>();
  final Rxn<GashaponRolledRewardItemModel> rolledRewardItem =
      Rxn<GashaponRolledRewardItemModel>();
  final RxList<GashaponRewardModel> gashaponRewards =
      <GashaponRewardModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Schedule initial data load after build phase
    Future.microtask(_loadInitialData);
  }

  Future<void> _loadInitialData() async {
    // Get challenge, challenge id from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      // Get claim rewards flag
      isClaimRewardsAndViewResultsClicked.value =
          args['isClaimRewardsAndViewResultsClicked'] as bool;

      // Get challenge object
      if (args['challenge'] != null) {
        challenge.value = args['challenge'] as ChallengeWithJoinedTeamModel;
      }

      // Get challenge id and load challenge
      final challengeId = args['challengeId'] as String;

      await _initialGashaponAndUserProgress(challengeId);
    } else {
      error.value = 'No arguments found';
      logger.e('No arguments found');
    }
  }

  Future<void> _initialGashaponAndUserProgress(String challengeId) async {
    isLoading.value = true;

    try {
      await _refreshChallengeAndLoadGashapon(challengeId);
      if (challenge.value!.isJoined) await _loadUserProgress(challengeId);
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading initial data', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadGashaponMachine(String challengeId) async {
    try {
      final result =
          await _challengeRepository.getChallengeGashaponMachine(challengeId);

      switch (result) {
        case Ok():
          gashaponMachine.value = result.value;
          logger.d(
            'Loaded challenge gashapon machine for challengeId: $challengeId',
          );
        case Error():
          error.value = result.error.toString();
          logger
              .e('Failed to load challenge gashapon machine: ${result.error}');
      }
    } catch (e) {
      logger.e('Error loading challenge gashapon machine', error: e);
    }
  }

  Future<void> _loadGashaponRewards(String gashaponMachineId) async {
    try {
      final result = await _gashaponRepository
          .getGashaponRewardsByGashaponMachineId(gashaponMachineId);

      switch (result) {
        case Ok():
          gashaponRewards.value = result.value;
          logger.d(
            'Loaded gashapon rewards for gashaponMachineId: $gashaponMachineId',
          );
        case Error():
          gashaponRewardError.value = result.error.toString();
          logger.e('Failed to load gashapon rewards: ${result.error}');
      }
    } catch (e) {
      logger.e('Error loading gashapon rewards', error: e);
    }
  }

  Future<void> _loadUserProgress(String challengeId) async {
    try {
      final result = await _challengeController.loadUserProgress(challengeId);

      if (result != null) {
        logger.d('Loaded user progress for challengeId: $challengeId');
        availableRolls.value = result.rollAmount;
      } else {
        error.value = 'Failed to load user progress';
        logger.e('Failed to load user progress for challengeId: $challengeId');
      }
    } catch (e) {
      logger.e('Error loading user progress', error: e);
    }
  }

  Future<void> _refreshChallengeAndLoadGashapon(String challengeId) async {
    try {
      final refreshedChallenge =
          await _challengeController.loadChallengeById(challengeId);

      if (refreshedChallenge != null) {
        challenge.value = refreshedChallenge;

        await _loadUserProgress(challengeId);

        await _loadGashaponMachine(challenge.value!.id);
        if (gashaponMachine.value != null) {
          await _loadGashaponRewards(gashaponMachine.value!.id);
        } else {
          error.value = 'Gashapon machine not found for this challenge';
          logger.e(
            'Gashapon machine not found for challengeId: ${challenge.value!.id}',
          );
        }
      } else {
        error.value = 'Challenge not found during refresh';
        logger.e('Challenge not found during refresh');
      }
    } catch (e) {
      logger.e('Error refreshing gashapon', error: e);
    }
  }

  Future<bool> rollGashaponMachine(String gashaponMachineId) async {
    isRolling.value = true;

    try {
      final result = await _gashaponRepository.rollGashaponMachine(
        gashaponMachineId: gashaponMachineId,
      );

      switch (result) {
        case Ok():
          logger.d('Gashapon machine rolled successfully');
          rolledRewardItem.value = result.value;
          return true;
        case Error():
          logger.e('Failed to roll gashapon machine: ${result.error}');
          Get.snackbar(
            'Error',
            'Failed to roll gashapon machine',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
          return false;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to roll gashapon machine: $error',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      logger.e('Error rolling gashapon machine', error: e);
      return false;
    } finally {
      isRolling.value = false;
    }
  }

  //   try {
  //     final rolledItem =
  //         await _challengeController.rollGashaponMachine(gashaponMachineId);
  //     if (rolledItem != null) {
  //       rolledRewardItem.value = rolledItem;
  //       return true;
  //     }
  //     return false;
  //   } catch (error) {
  //     logger.e('Error rolling gashapon machine', error: error);
  //     return false;
  //   } finally {
  //     isRolling.value = false;
  //   }
  // }

  Future<void> refreshGashapon(String challengeId) async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;

    try {
      await _refreshChallengeAndLoadGashapon(challengeId);
      await _loadUserProgress(challengeId);
    } catch (e) {
      logger.e('Error refreshing gashapon', error: e);
    } finally {
      isLoading.value = false;
    }
  }
}
