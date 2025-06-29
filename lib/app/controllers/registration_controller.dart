import 'package:country_code_picker/country_code_picker.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/register_request_model.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/utils/dio_error_helper.dart';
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
  final birthDate = ''.obs;
  final address1 = ''.obs;
  final address2 = ''.obs;

  // Loading state
  final isLoading = false.obs;

  Future<Result<void>> register() async {
    isLoading.value = true;
    logger.d(username.toString());
    final result = await _authRepository.register(
      username: username.toString(),
      password: password.toString(),
      phone: phoneNumber.toString(),
      countryCode: countryCode.toString(),
      email: email.toString(),
      firstName: firstName.toString(),
      lastName: lastName.toString(),
      birthdate: DateTime.utc(2002, 04, 02),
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
      final msg = extractErrorDetail(result.error as DioException);
      logger.e(msg, error: result.error);
      return Result.error(Exception(msg));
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
}
