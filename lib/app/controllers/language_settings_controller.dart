import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/utils/logger.dart';

class LanguageSettingsController extends GetxController {
  final RxString selectedLanguage = 'en'.obs;

  // Available languages
  final List<LanguageOption> languages = [
    LanguageOption(
      code: 'en',
      name: 'English (US)',
      flag: '🇺🇸',
      isAvailable: true,
    ),
    LanguageOption(
      code: 'th',
      name: 'ภาษาไทย',
      flag: '🇹🇭',
      isAvailable: true,
    ),
    LanguageOption(
      code: 'zh',
      name: '中国人',
      flag: '🇨🇳',
      isAvailable: false,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    // Get current locale
    final currentLocale = Get.locale;
    if (currentLocale != null) {
      selectedLanguage.value = currentLocale.languageCode;
    }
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

      // Create locale
      Locale locale;
      switch (languageCode) {
        case 'en':
          locale = const Locale('en', 'US');
        case 'th':
          locale = const Locale('th', 'TH');
        default:
          locale = const Locale('en', 'US');
      }

      // Update selected language
      selectedLanguage.value = languageCode;

      // Change locale using GetX
      Get.updateLocale(locale);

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

class LanguageOption {
  LanguageOption({
    required this.code,
    required this.name,
    required this.flag,
    required this.isAvailable,
  });
  final String code;
  final String name;
  final String flag;
  final bool isAvailable;
}
