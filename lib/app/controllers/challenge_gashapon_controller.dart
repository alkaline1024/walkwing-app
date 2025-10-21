import 'package:get/get.dart';
import 'package:walkwing/app/controllers/challenge_detail_controller.dart';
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
    required ChallengeDetailController challengeDetailController,
  })  : _challengeRepository = challengeRepository,
        _gashaponRepository = gashaponRepository,
        _challengeDetailController = challengeDetailController;

  final ChallengeRepository _challengeRepository;
  final GashaponRepository _gashaponRepository;

  final ChallengeDetailController _challengeDetailController;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isClaimRewardsAndViewResultsClicked = false.obs;
  final RxnString error = RxnString();
  final RxnString gashaponRewardError = RxnString();
  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();

  final Rxn<GashaponMachineModel> gashaponMachine = Rxn<GashaponMachineModel>();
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

      await _initialGashapon(challengeId);
    } else {
      error.value = 'No arguments found';
      logger.e('No arguments found');
    }
  }

  Future<void> _initialGashapon(String challengeId) async {
    isLoading.value = true;

    try {
      await _refreshChallengeAndLoadGashapon(challengeId);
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

  Future<void> _refreshChallengeAndLoadGashapon(String challengeId) async {
    try {
      final refreshedChallenge =
          await _challengeDetailController.loadChallengeById(challengeId);

      if (refreshedChallenge != null) {
        challenge.value = refreshedChallenge;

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

  Future<void> refreshGashapon(String challengeId) async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;

    try {
      await _refreshChallengeAndLoadGashapon(challengeId);
    } catch (e) {
      logger.e('Error refreshing gashapon', error: e);
    } finally {
      isLoading.value = false;
    }
  }
}
