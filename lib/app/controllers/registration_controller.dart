import 'package:country_code_picker/country_code_picker.dart';
import 'package:get/get.dart';

class RegistrationController extends GetxController {
  // Form fields
  final username = ''.obs;
  final firstName = ''.obs;
  final lastName = ''.obs;
  final email = ''.obs;
  final countryCode = ''.obs;
  final country = ''.obs;
  final province = ''.obs;
  final district = ''.obs;
  final subdistrict = ''.obs;
  final phone = ''.obs;
  final gender = ''.obs;
  final birthDate = ''.obs;

  // Loading state
  final isLoading = false.obs;

  Future<void> submit() async {
    if (isLoading.value) return;
    isLoading.value = true;
    // TODO: Add registration logic here
    await Future.delayed(const Duration(seconds: 1));
    isLoading.value = false;
    // TODO: Show success or error
  }

  void updateCountry(CountryCode? code) {
    if (code != null) {
      countryCode.value = code.dialCode.toString();
      country.value = code.name.toString();
    }
  }
}
