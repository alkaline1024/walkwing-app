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

  Future<ChallengeModel?> loadChallengeById(String id) async {
    isLoading.value = true;
    error.value = null;

    try {
      final result = await _challengeRepository.getChallengeById(id);

      switch (result) {
        case Ok():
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
    final result = await loadChallengeById(id);
    // Update challenge in the list
    if (result != null) {
      final index = challenges.indexWhere((challenge) => challenge.id == id);
      challenges[index] = result;

      // ignore: unawaited_futures
      Get.offNamed(
        AppRoutes.CHALLENGE_DETAIL,
        arguments: result,
        preventDuplicates: false,
      );
    }
  }

  ChallengeModel? getChallengeById(String id) {
    try {
      return challenges.firstWhere((challenge) => challenge.id == id);
    } catch (e) {
      logger.w('Challenge with id $id not found');
      return null;
    }
  }

  void toggleAcceptTermsAndConditions() {
    isAcceptTermssAndConditions.value = !isAcceptTermssAndConditions.value;
  }
}
