import 'package:get/get.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/l10n/l10n.dart';

class NotificationSettingsController extends GetxController {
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
      // TODO(cotton): Load notification settings from storage/API
      // For now, default to false
      notificationsEnabled.value = false;
    } catch (e) {
      logger.e('Error loading notification settings: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleNotifications() async {
    try {
      isLoading.value = true;

      // Toggle the notification state
      final newState = !notificationsEnabled.value;

      // TODO(cotton): Implement actual notification permission request
      // For now, just update the state
      notificationsEnabled.value = newState;

      // TODO(cotton): Save to storage/API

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
