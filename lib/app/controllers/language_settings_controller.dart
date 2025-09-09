import 'package:get/get.dart';
import 'package:walkwing/app/data/services/locale_service.dart';
import 'package:walkwing/app/utils/logger.dart';

class LanguageSettingsController extends GetxController {
  final RxString selectedLanguage = 'en'.obs;

  // Available languages sourced from LocaleService
  List<LanguageOption> get languages => LocaleService.instance.languages;

  @override
  void onInit() {
    super.onInit();
    // Initialize current selection from app's active/stored locale
    final currentLocale = Get.locale ?? LocaleService.instance.locale;
    selectedLanguage.value = currentLocale.languageCode;
  }

  void changeLanguage(String languageCode) {
    try {
      // Find the language option
      final language =
          languages.firstWhere((lang) => lang.code == languageCode);

      if (!language.isAvailable) {
        Get.snackbar(
          'Coming Soon',
          'This language will be available soon',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
        return;
      }

      // Update selected language and persist
      selectedLanguage.value = languageCode;
      LocaleService.instance.updateLocaleByCode(languageCode);

      logger.i('Language changed to: $languageCode');

      Get.snackbar(
        'Success',
        'Language changed successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      logger.e('Error changing language: $e');
      Get.snackbar(
        'Error',
        'Failed to change language',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  bool isLanguageSelected(String languageCode) {
    return selectedLanguage.value == languageCode;
  }
}
