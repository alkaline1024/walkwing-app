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
  final RxnString error = RxnString();
  final Rxn<ChallengeModel> challenge = Rxn<ChallengeModel>();

  final Rxn<GashaponMachineModel> gashaponMachine = Rxn<GashaponMachineModel>();
  final RxList<GashaponRewardModel> gashaponRewards =
      <GashaponRewardModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Get challenge from arguments
    final args = Get.arguments;
    if (args is ChallengeModel) {
      challenge.value = args;
      error.value = null;
      isLoading.value = true;

      try {
        await _loadGashaponMachine(challenge.value!.id);
        if (gashaponMachine.value != null) {
          await _loadGashaponRewards(gashaponMachine.value!.id);
        } else {
          error.value = 'Gashapon machine not found for this challenge';
          logger.e(
            'Gashapon machine not found for challengeId: ${challenge.value!.id}',
          );
        }
      } catch (e) {
        logger.e('Error loading initial data', error: e);
        error.value = e.toString();
      } finally {
        isLoading.value = false;
      }
    } else {
      isLoading.value = false;
      error.value = 'Challenge not found';
      logger.e('Challenge not found in arguments');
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
      error.value = e.toString();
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
          error.value = result.error.toString();
          logger.e('Failed to load gashapon rewards: ${result.error}');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading gashapon rewards', error: e);
    }
  }

  Future<void> refreshGashapon() async {
    // Prevent multiple simultaneous loads
    if (isLoading.value) return;

    error.value = null;
    isLoading.value = true;

    try {
      final refreshedChallenge =
          await _challengeController.loadChallengeById(challenge.value!.id);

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
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
