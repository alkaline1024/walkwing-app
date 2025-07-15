import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class RegistrationController extends GetxController {
  RegistrationController({
    required AuthRepository authRepository,
  }) : _authRepository = authRepository;

  final AuthRepository _authRepository;

  final genderlist = ['Male', 'Female', 'Other'];

  // Form fields
  final username = ''.obs;
  final password = ''.obs;
  final firstName = ''.obs;
  final lastName = ''.obs;
  final email = ''.obs;
  final countryCode = ''.obs;
  final country = ''.obs;
  final province = ''.obs;
  final district = ''.obs;
  final subdistrict = ''.obs;
  final zipCode = ''.obs;
  final phoneNumber = ''.obs;
  final gender = ''.obs;
  final birthDate = DateTime.now().obs;
  final address1 = ''.obs;
  final address2 = ''.obs;

  // Loading state
  final isLoading = false.obs;

  Future<Result<void>> register() async {
    isLoading.value = true;
    final result = await _authRepository.register(
      username: username.toString(),
      password: password.toString(),
      phone: phoneNumber.toString(),
      countryCode: countryCode.toString(),
      email: email.toString(),
      firstName: firstName.toString(),
      lastName: lastName.toString(),
      birthdate: birthDate.value,
      gender: gender.toString(),
      address: Address(
        address1: address1.toString(),
        address2: address2.toString(),
        city: subdistrict.toString(),
        country: country.toString(),
        state: province.toString(),
        zipCode: zipCode.toString(),
      ),
    );
    isLoading.value = false;
    // TODO: handle more errors
    if (result is Error) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  void updateCountry(CountryCode? code) {
    if (code != null) {
      countryCode.value = code.dialCode.toString();
      country.value =
          code.code.toString(); // use code bacause name change based on Locale
    }
  }

  Future<void> handleRegistrationResult(
      BuildContext context, Result<void> result) async {
    if (result is Ok) {
      Get.snackbar(
        'Successfully registered',
        'Continue to OTP verification',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.primary,
      );
      await Get.offAllNamed<void>(AppRoutes.OTP);
    } else if (result is Error) {
      Get.snackbar(
        'Failed to Register',
        exceptionToMessage(result.error),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }
}
