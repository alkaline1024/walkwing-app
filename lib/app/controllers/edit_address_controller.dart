import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class EditAddressController extends GetxController {
  EditAddressController({
    required UserRepository userRepository,
  }) : _userRepository = userRepository;

  final UserRepository _userRepository;

  // Form key for validation
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  // Observable variables
  final RxString addressLine1 = ''.obs;
  final RxString addressLine2 = ''.obs;
  final RxString city = ''.obs;
  final RxString state = ''.obs;
  final RxString zipCode = ''.obs;
  final RxString country = ''.obs;

  // Loading state
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentAddressData();
  }

  void _loadCurrentAddressData() {
    final user = _userRepository.user;
    if (user != null && user.address is Map<String, dynamic>) {
      final addr = Address.fromJson(user.address as Map<String, dynamic>);
      addressLine1.value = addr.address1?.toString() ?? '';
      addressLine2.value = addr.address2?.toString() ?? '';
      city.value = addr.city?.toString() ?? '';
      state.value = addr.state?.toString() ?? '';
      zipCode.value = addr.zipCode?.toString() ?? '';
      country.value = addr.country;
    }
  }

  void updateCountry(CountryCode countryCode) {
    country.value = countryCode.code ?? '';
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

  Future<void> saveAddressInfo() async {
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

      // Create Address object with updated data
      final address = Address(
        country: country.value.isNotEmpty ? country.value : 'TH',
        city: city.value,
        state: state.value,
        zipCode: zipCode.value,
        address1: addressLine1.value,
        address2: addressLine2.value,
      );

      // Create UpdateUserInfo object with existing user data and new address
      final updateInfo = UpdateUserInfo.fromJson(user.toJson()).copyWith(
        address: address,
      );

      final result = await _userRepository.updateUser(updateInfo);

      switch (result) {
        case Ok():
          Get.back(result: true, closeOverlays: true);
          Get.snackbar(
            'Success',
            'Address information updated successfully',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.primary,
            colorText: Get.theme.colorScheme.onPrimary,
          );
        case Error():
          Get.snackbar(
            'Error',
            'Failed to update address information: ${result.error}',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
      }
    } catch (e) {
      logger.e('Error updating address info: $e');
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
