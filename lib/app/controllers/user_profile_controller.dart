import 'package:get/get.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UserProfileController extends GetxController {
  final UsernameLoginController _authController =
      Get.find<UsernameLoginController>();
  final UserRepository _userRepository = Get.find<UserRepository>();

  // Observable variables
  final RxString username = ''.obs;
  final RxString tagName = ''.obs;
  final RxString profileImagePath = ''.obs;
  final RxString firstName = ''.obs;
  final RxString lastName = ''.obs;
  final RxString email = ''.obs;
  final RxString phoneNumber = ''.obs;
  final RxString gender = ''.obs;
  final RxString birthDate = ''.obs;
  final RxString addressLine1 = ''.obs;
  final RxString addressLine2 = ''.obs;
  final RxString city = ''.obs;
  final RxString state = ''.obs;
  final RxString zipCode = ''.obs;
  final RxString country = ''.obs;
  final RxInt totalSteps = 0.obs;

  // Badges list
  final RxList<String> badges = <String>[].obs;

  // Loading states
  final RxBool isLoading = false.obs;
  final RxBool isUpdatingProfile = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {
    isLoading.value = true;
    try {
      // Fetch user data from repository
      final result = await _userRepository.fetchUser();
      if (result is Ok<void>) {
        final user = _userRepository.user;
        if (user != null) {
          username.value = (user.username as String?) ?? '';
          tagName.value = '@${username.value.toLowerCase()}';
          firstName.value = (user.firstName as String?) ?? '';
          lastName.value = (user.lastName as String?) ?? '';
          email.value = (user.email as String?) ?? '';
          phoneNumber.value = (user.phone as String?) ?? '';
          gender.value = (user.gender as String?) ?? '';
          birthDate.value = (user.birthdate as String?) ?? '';

          // Parse address if available
          if (user.address != null) {
            // TODO(cotton): Parse address fields properly
            addressLine1.value = 'Apartment 1';
            addressLine2.value = '43/7';
            city.value = 'Hatyai';
            state.value = 'Songkhla';
            zipCode.value = '90110';
            country.value = 'Thailand';
          }
        }
      }

      // Mock data for now - replace with actual API calls
      totalSteps.value = 10000;

      // Mock badges
      badges.value = [
        'assets/images/badge1.png',
        'assets/images/badge2.png',
        'assets/images/badge3.png',
        'assets/images/badge4.png',
      ];
    } catch (e) {
      logger.e('Error loading user profile: $e');
      Get.snackbar(
        'Error',
        'Failed to load profile data',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImageFromCamera() async {
    try {
      // TODO(cotton): Implement camera functionality when image_picker is available
      Get.snackbar(
        'Info',
        'Camera functionality coming soon',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      logger.e('Error picking image from camera: $e');
      Get.snackbar(
        'Error',
        'Failed to capture image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      // TODO(cotton): Implement gallery functionality when image_picker is available
      Get.snackbar(
        'Info',
        'Gallery functionality coming soon',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      logger.e('Error picking image from gallery: $e');
      Get.snackbar(
        'Error',
        'Failed to select image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  Future<void> deleteProfilePicture() async {
    try {
      profileImagePath.value = '';
      await updateProfilePicture();
      Get.snackbar(
        'Success',
        'Profile picture removed',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      logger.e('Error deleting profile picture: $e');
      Get.snackbar(
        'Error',
        'Failed to remove profile picture',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  Future<void> updateProfilePicture() async {
    isUpdatingProfile.value = true;
    try {
      // TODO(cotton): Implement API call to update profile picture
      await Future<void>.delayed(const Duration(seconds: 1)); // Mock API call
      logger.i('Profile picture updated successfully');
    } catch (e) {
      logger.e('Error updating profile picture: $e');
      Get.snackbar(
        'Error',
        'Failed to update profile picture',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isUpdatingProfile.value = false;
    }
  }

  void navigateToLanguageSettings() {
    Get.toNamed(AppRoutes.LANGUAGE_SETTINGS);
  }

  void navigateToNotifications() {
    Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS);
  }

  void navigateToTermsAndConditions() {
    Get.toNamed(AppRoutes.TERMS_CONDITIONS);
  }

  void logout() {
    final result = _authController.logout();
    switch (result) {
      case Ok():
        Get.offAllNamed<void>(AppRoutes.LOGIN_OPTION);
      case Error():
        Get.snackbar(
          'Error',
          'Failed to logout',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
    }
  }
}
