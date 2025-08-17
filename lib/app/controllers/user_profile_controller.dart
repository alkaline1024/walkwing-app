import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UserProfileController extends GetxController {
  UserProfileController({
    required UsernameLoginController authController,
    required UserRepository userRepository,
  })  : _authController = authController,
        _userRepository = userRepository;

  final UsernameLoginController _authController;
  final UserRepository _userRepository;
  final ImagePicker _imagePicker = ImagePicker();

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

          if (user.address is Map<String, dynamic>) {
            final addr = user.address as Map<String, dynamic>;
            addressLine1.value = (addr['addressLine1'] as String?) ?? '';
            addressLine2.value = (addr['addressLine2'] as String?) ?? '';
            city.value = (addr['city'] as String?) ?? '';
            state.value = (addr['state'] as String?) ?? '';
            zipCode.value = (addr['zipCode'] as String?) ?? '';
            country.value = (addr['country'] as String?) ?? '';
          }

          totalSteps.value = user.totalSteps;

          // Mock badges for now - replace with actual badge images from displayBadges
          badges.value = [
            'assets/images/badge1.png',
            'assets/images/badge2.png',
            'assets/images/badge3.png',
            'assets/images/badge4.png',
          ];
        }
      }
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
    isUpdatingProfile.value = true;
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );

      if (pickedFile != null) {
        final imageFile = File(pickedFile.path);
        await _uploadProfileImage(imageFile);
      }
    } catch (e) {
      logger.e('Error picking image from camera: $e');
      Get.snackbar(
        'Error',
        'Failed to capture image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isUpdatingProfile.value = false;
    }
  }

  Future<void> pickImageFromGallery() async {
    isUpdatingProfile.value = true;
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );

      if (pickedFile != null) {
        final imageFile = File(pickedFile.path);
        await _uploadProfileImage(imageFile);
      }
    } catch (e) {
      logger.e('Error picking image from gallery: $e');
      Get.snackbar(
        'Error',
        'Failed to select image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isUpdatingProfile.value = false;
    }
  }

  /// Upload profile image to backend
  Future<void> _uploadProfileImage(File imageFile) async {
    try {
      final result = await _userRepository.uploadProfileImage(imageFile);

      if (result is Ok<User>) {
        Get.snackbar(
          'Success',
          'Profile picture updated successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );

        // Image version is automatically incremented in repository
        // All UserAvatar widgets will automatically update via reactive repository
        await refreshProfile();
      } else if (result is Error<User>) {
        Get.snackbar(
          'Error',
          'Failed to update profile picture: ${result.error}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      }
    } catch (e) {
      logger.e('Error uploading profile image: $e');
      Get.snackbar(
        'Error',
        'Failed to upload profile picture',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  Future<void> deleteProfilePicture() async {
    isUpdatingProfile.value = true;
    try {
      final result = await _userRepository.deleteProfileImage();

      if (result is Ok<User>) {
        profileImagePath.value = '';
        // Image version is automatically incremented in repository
        Get.snackbar(
          'Success',
          'Profile picture removed successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );
      } else if (result is Error<User>) {
        Get.snackbar(
          'Error',
          'Failed to remove profile picture: ${result.error}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      }
    } catch (e) {
      logger.e('Error deleting profile picture: $e');
      Get.snackbar(
        'Error',
        'Failed to remove profile picture',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isUpdatingProfile.value = false;
    }
  }

  /// Change user password
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    isUpdatingProfile.value = true;
    try {
      final result = await _userRepository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      );

      if (result is Ok<User>) {
        Get.snackbar(
          'Success',
          'Password changed successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );
      } else if (result is Error<User>) {
        Get.snackbar(
          'Error',
          'Failed to change password: ${result.error}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      }
    } catch (e) {
      logger.e('Error changing password: $e');
      Get.snackbar(
        'Error',
        'Failed to change password',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isUpdatingProfile.value = false;
    }
  }

  /// Get current user ID for avatar display (reactive)
  String? get currentUserId => _userRepository.user?.id;

  /// Refresh profile data
  Future<void> refreshProfile() async {
    await loadUserProfile();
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
