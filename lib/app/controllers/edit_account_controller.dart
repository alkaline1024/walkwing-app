import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class EditAccountController extends GetxController {
  EditAccountController({
    required UserRepository userRepository,
  }) : _userRepository = userRepository;

  final UserRepository _userRepository;

  // Form key for validation
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  // Observable variables
  final RxString firstName = ''.obs;
  final RxString lastName = ''.obs;
  final RxString email = ''.obs;
  final RxString phone = ''.obs;
  final RxString gender = ''.obs;
  final Rx<DateTime> birthDate = DateTime.now().obs;
  final List<String> genderList = AppInformation.genderList;

  // Loading state
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentUserData();
  }

  void _loadCurrentUserData() {
    final user = _userRepository.user;
    if (user != null) {
      firstName.value = (user.firstName as String?) ?? '';
      lastName.value = (user.lastName as String?) ?? '';
      email.value = (user.email as String?) ?? '';
      phone.value = (user.phone as String?) ?? '';

      // Normalize gender value to match dropdown options
      final userGender = (user.gender as String?) ?? '';
      gender.value = _normalizeGenderForUI(userGender);

      // Parse birth date string
      final birthDateStr = (user.birthdate as String?) ?? '';
      if (birthDateStr.isNotEmpty) {
        try {
          birthDate.value = DateTime.parse(birthDateStr);
        } catch (e) {
          logger.w('Failed to parse birth date: $birthDateStr');
          birthDate.value = DateTime.now();
        }
      }
    }
  }

  String _normalizeGenderForUI(String gender) {
    switch (gender.toLowerCase()) {
      case 'male':
        return 'Male';
      case 'female':
        return 'Female';
      case 'other':
        return 'Other';
      default:
        return gender.isNotEmpty && genderList.contains(gender) ? gender : '';
    }
  }

  String _normalizeGenderForAPI(String gender) {
    // Convert UI gender back to API format (lowercase)
    return gender.toLowerCase();
  }

  bool validateForm() {
    final currentState = formKey.currentState;
    if (currentState == null) {
      Get.snackbar(
        'Error',
        'Form is not initialized properly',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return false;
    }

    final isValid = currentState.validate();
    if (!isValid) {
      Get.snackbar(
        'Validation Error',
        'Please fix the errors in the form before saving',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return false;
    }

    // Save form state to update the controller values
    currentState.save();
    return true;
  }

  Future<void> saveAccountInfo() async {
    // Validate form before proceeding
    if (!validateForm()) {
      return;
    }
    isLoading.value = true;
    try {
      final user = _userRepository.user;
      if (user == null) {
        throw Exception('User data not available');
      }

      // Create UpdateUserInfo object
      final updateInfo = UpdateUserInfo(
        username: user.username.toString(),
        email: email.value,
        phone: phone.value,
        countryCode: (user.countryCode as String?) ?? 'TH',
        firstName: firstName.value,
        lastName: lastName.value,
        gender: _normalizeGenderForAPI(gender.value), // Send lowercase to API
        birthdate: birthDate.value,
        address: user.address != null
            ? Address.fromJson(user.address as Map<String, dynamic>)
            : const Address(country: 'TH'),
      );
      final result = await _userRepository.updateUser(updateInfo);

      switch (result) {
        case Ok():
          Get.back(result: true, closeOverlays: true);
          Get.snackbar(
            'Success',
            'Account information updated successfully',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.primary,
            colorText: Get.theme.colorScheme.onPrimary,
          );
        case Error():
          Get.snackbar(
            'Error',
            'Failed to update account information: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
      }
    } catch (e) {
      logger.e('Error updating account info: $e');
      Get.snackbar(
        'Error',
        'An unexpected error occurred',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
