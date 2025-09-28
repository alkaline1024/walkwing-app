import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/data/services/thailand_address_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class RegistrationController extends GetxController {
  RegistrationController({
    required AuthRepository authRepository,
  }) : _authRepository = authRepository {
    _initThailandAddressData();
  }

  final AuthRepository _authRepository;

  final genderlist = AppInformation.genderList;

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
  final _thailandCountryIsoCode = 'TH';

  // Loading state
  final isLoading = false.obs;

  // Address lists for dropdowns
  final RxList<String> provinceList = <String>[].obs;
  final RxList<String> districtList = <String>[].obs;
  final RxList<String> subdistrictList = <String>[].obs;
  final RxList<String> zipCodeList = <String>[].obs;

  // For global address picker
  final RxList<String> globalStateList = <String>[].obs;
  final RxList<String> globalCityList = <String>[].obs;

  // Track if Thailand is selected
  final isThailand = true.obs;
  String get defaultCountryIsoCode => _thailandCountryIsoCode;

  Future<void> _initThailandAddressData() async {
    await ThailandAddressService.load();
    provinceList.value = ThailandAddressService.getProvinces();
  }

  Future<Result<void>> register() async {
    isLoading.value = true;

    Address addressData;
    if (isThailand.value) {
      // For Thailand: use the structured address fields
      addressData = Address(
        address1: address1.toString(),
        address2: address2.toString(),
        city: subdistrict.toString(),
        country: country.toString(),
        state: province.toString(),
        zipCode: zipCode.toString(),
      );
    } else {
      // For non-Thailand: use the single address field
      addressData = Address(
        address1: address1.toString(),
        address2: '',
        city: '',
        country: country.toString(),
        state: '',
        zipCode: '',
      );
    }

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
      address: addressData,
    );
    isLoading.value = false;
    if (result is Error) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  void updateCountry(CountryCode? code) {
    logger.d(code?.code);
    if (code != null) {
      country.value = code.code.toString();
      countryCode.value = code.dialCode.toString();
      isThailand.value = code.code == _thailandCountryIsoCode;
    }
  }

  // DEBUG: Skip to step 2 with autofill
  void debugAutoFillForm() {
    username.value = 'testuser';
    password.value = 'Testuser123';
    firstName.value = 'Test';
    lastName.value = 'User';
    email.value = 'test@example.com';
    phoneNumber.value = '0812345678';
    country.value = _thailandCountryIsoCode;
    province.value = 'Bangkok';
    district.value = 'Pathum Wan';
    subdistrict.value = 'Lumphini';
    zipCode.value = '10330';
    address1.value =
        '123 Test Street, Test City, Test Country'; // For non-Thailand testing
    gender.value = 'Male';
    birthDate.value = DateTime(1990);
    districtList.value = ThailandAddressService.getDistricts(province.value);
    subdistrictList.value =
        ThailandAddressService.getSubdistricts(province.value, district.value);
    zipCodeList.value = ThailandAddressService.getPostalCodes(
      province.value,
      district.value,
      subdistrict.value,
    );
  }

  void updateProvince(String? province) {
    if (province == null || !isThailand.value) return;
    this.province.value = province;
    districtList.value = ThailandAddressService.getDistricts(province);
    subdistrictList.clear();
    zipCodeList.clear();
    district.value = '';
    subdistrict.value = '';
    zipCode.value = '';
  }

  void updateDistrict(String? district) {
    if (district == null || !isThailand.value) return;
    this.district.value = district;
    subdistrictList.value =
        ThailandAddressService.getSubdistricts(province.value, district);
    zipCodeList.clear();
    subdistrict.value = '';
    zipCode.value = '';
  }

  void updateSubdistrict(String? subdistrict) {
    if (subdistrict == null || !isThailand.value) return;
    this.subdistrict.value = subdistrict;
    zipCodeList.value = ThailandAddressService.getPostalCodes(
      province.value,
      district.value,
      subdistrict,
    );
    zipCode.value = zipCodeList.isNotEmpty ? zipCodeList.first : '';
  }

  void updateZipCode(String? zip) {
    if (zip == null || !isThailand.value) return;
    zipCode.value = zip;
  }

  // For global picker (country_state_city_picker)
  void updateGlobalState(String? state) {
    if (state == null || isThailand.value) return;
    province.value = state;
    // You may want to update globalCityList here if using a custom dataset
  }

  void updateGlobalCity(String? city) {
    if (city == null || isThailand.value) return;
    district.value = city;
  }

  Future<void> handleRegistrationResult(
    BuildContext context,
    Result<void> result,
  ) async {
    if (result is Ok) {
      Get.snackbar(
        context.l10n.successfullyRegistered,
        context.l10n.continueToOtpVerification,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.primary,
      );
      // await Get.offAllNamed<void>(AppRoutes.OTP); // Disable for now
      await Get.offAllNamed(AppRoutes.HOME);
    } else if (result is Error) {
      Get.snackbar(
        context.l10n.failedToRegister,
        exceptionToMessage(result.error),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }
}
