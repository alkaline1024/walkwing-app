import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/content_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class IntroController extends GetxController {
  IntroController({
    required ContentRepository contentRepository,
  }) : _contentRepository = contentRepository;

  final ContentRepository _contentRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxnString error = RxnString();
  final RxList<Introduction> introductions = <Introduction>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    isLoading.value = true;
    await loadIntroductions();
  }

  Future<void> loadIntroductions() async {
    try {
      final result = await _contentRepository.getIntroductions();
      switch (result) {
        case Ok():
          // set introduction value and add image url to each introduction
          introductions.value = result.value;
          logger.d('introductions $introductions');
          error.value = null;
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load introductions: ${result.error}');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading introductions', error: e);
    } finally {
      isLoading.value = false;
    }
  }
}
