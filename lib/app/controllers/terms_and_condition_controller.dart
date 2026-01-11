import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/content_repository.dart';
import 'package:walkwing/app/data/services/locale_service.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class TermsAndConditionController extends GetxController {
  TermsAndConditionController({
    required ContentRepository contentRepository,
  }) : _contentRepository = contentRepository;

  final ContentRepository _contentRepository;

  final RxString termsAndConditionContent = ''.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTermsAndCondition();
  }

  Future<void> _loadTermsAndCondition() async {
    isLoading.value = true;
    try {
      final result = await _contentRepository.getTermsAndCondition();
      switch (result) {
        case Ok():
          termsAndConditionContent.value = result.value?.content ?? '';
        case Error():
          logger.e('Failed to load terms and conditions: ${result.error}');
          termsAndConditionContent.value = '';
      }
    } catch (e) {
      logger.e('Error loading terms and conditions', error: e);
      termsAndConditionContent.value = '';
    } finally {
      isLoading.value = false;
    }
  }
}
