import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/data/services/thailand_address_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class RegistrationController extends GetxController {
  RegistrationController({
    required AuthRepository authRepository,
  }) : _authRepository = authRepository {
    _initThailandAddressData();
  }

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

  // Address lists for dropdowns
  final RxList<String> provinceList = <String>[].obs;
  final RxList<String> districtList = <String>[].obs;
  final RxList<String> subdistrictList = <String>[].obs;
  final RxList<String> zipCodeList = <String>[].obs;

  // For global address picker
  final RxList<String> globalStateList = <String>[].obs;
  final RxList<String> globalCityList = <String>[].obs;

  // Track if Thailand is selected
  final isThailand = false.obs;

  Future<void> _initThailandAddressData() async {
    await ThailandAddressService.load();
    provinceList.value = ThailandAddressService.getProvinces();
  }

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
      country.value = code.code.toString();
      isThailand.value = code.code == 'TH';
      if (isThailand.value) {
        provinceList.value = ThailandAddressService.getProvinces();
        districtList.clear();
        subdistrictList.clear();
        zipCodeList.clear();
        province.value = '';
        district.value = '';
        subdistrict.value = '';
        zipCode.value = '';
      } else {
        provinceList.clear();
        districtList.clear();
        subdistrictList.clear();
        zipCodeList.clear();
        province.value = '';
        district.value = '';
        subdistrict.value = '';
        zipCode.value = '';
      }
    }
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
