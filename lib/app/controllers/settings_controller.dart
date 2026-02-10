import 'package:get/get.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/l10n/l10n.dart';

class SettingsController extends GetxController {
  final RxBool notificationsEnabled = false.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotificationSettings();
  }

  Future<void> loadNotificationSettings() async {
    isLoading.value = true;
    try {
      notificationsEnabled.value = false;
    } catch (e) {
      logger.e('Error loading notification settings: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // navigation
  void navigateToLanguageSettings() {
    Get.toNamed(AppRoutes.LANGUAGE_SETTINGS);
  }

  void navigateToTermsAndConditions() {
    Get.toNamed(AppRoutes.TERMS_CONDITIONS);
  }

  void navigateToIntro() {
    Get.toNamed(AppRoutes.INTRO);
  }

  Future<void> toggleNotifications() async {
    try {
      isLoading.value = true;

      final newState = !notificationsEnabled.value;

      notificationsEnabled.value = newState;
      logger.i('Notifications ${newState ? 'enabled' : 'disabled'}');

      final l10n = Get.context!.l10n;
      Get.snackbar(
        l10n.success,
        newState
            ? l10n.notificationsEnabledSuccess
            : l10n.notificationsDisabledSuccess,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      logger.e('Error toggling notifications: $e');
      final l10n = Get.context!.l10n;
      Get.snackbar(
        l10n.error,
        l10n.failedToUpdateNotificationSettings,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoading.value = false;
    }
  }

  String getStatusText() {
    final l10n = Get.context!.l10n;
    return notificationsEnabled.value
        ? l10n.notificationsEnabled
        : l10n.notificationsDisabled;
  }

  String getButtonText() {
    final l10n = Get.context!.l10n;
    return notificationsEnabled.value ? l10n.disable : l10n.enable;
  }
}
