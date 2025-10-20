import 'package:get/get.dart';
import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/repositories/challenge_repository.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeDetailController extends GetxController {
  ChallengeDetailController({required ChallengeRepository repository})
      : _challengeRepository = repository;

  final ChallengeRepository _challengeRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxBool isAcceptTermssAndConditions = false.obs;
  final RxnString error = RxnString();

  final Rxn<ChallengeWithJoinedTeamModel> challenge =
      Rxn<ChallengeWithJoinedTeamModel>();

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Get challenge id from arguments
    final args = Get.arguments;
    if (args is String) {
      await loadChallengeById(args);
    } else {
      error.value = 'Challenge ID not found in arguments';
      logger.e('Challenge ID not found in arguments');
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
