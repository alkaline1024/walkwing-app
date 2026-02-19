import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/services/thailand_address_service.dart';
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

  // Observable variables for manual address entry
  final RxString addressLine1 = ''.obs;
  final RxString addressLine2 = ''.obs;
  final RxString city = ''.obs;
  final RxString state = ''.obs;
  final RxString zipCode = ''.obs;
  final RxString country = ''.obs;

  // Thailand-specific address fields
  final RxString province = ''.obs;
  final RxString district = ''.obs;
  final RxString subdistrict = ''.obs;
  final RxString thailandZipCode = ''.obs;

  // Address lists for Thailand dropdowns
  final RxList<String> provinceList = <String>[].obs;
  final RxList<String> districtList = <String>[].obs;
  final RxList<String> subdistrictList = <String>[].obs;
  final RxList<String> zipCodeList = <String>[].obs;

  // Track if Thailand is selected
  final RxBool isThailand = true.obs;
  final String _thailandCountryIsoCode = 'TH';

  // Loading state
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initThailandAddressData();
    _loadCurrentAddressData();
  }

  Future<void> _initThailandAddressData() async {
    await ThailandAddressService.load();
    provinceList.value = ThailandAddressService.getProvinces();
  }

  void _loadCurrentAddressData() {
    final user = _userRepository.user;
    if (user != null && user.address is Map<String, dynamic>) {
      final addr = Address.fromJson(user.address as Map<String, dynamic>);

      // Set country first and determine if Thailand
      country.value = addr.country.isNotEmpty ? addr.country : 'TH';
      isThailand.value = country.value == _thailandCountryIsoCode;

      if (isThailand.value) {
        // For Thailand addresses, map to Thailand-specific fields
        province.value = addr.state?.toString() ?? '';
        subdistrict.value = addr.city?.toString() ?? '';
        thailandZipCode.value = addr.zipCode?.toString() ?? '';

        // Also load address lines for Thailand
        addressLine1.value = addr.address1?.toString() ?? '';
        addressLine2.value = addr.address2?.toString() ?? '';

        // Load dependent dropdowns if we have province data
        if (province.value.isNotEmpty) {
          districtList.value =
              ThailandAddressService.getDistricts(province.value);

          // Try to extract district from address1 or use reverse lookup
          if (subdistrict.value.isNotEmpty) {
            // Find the district that contains this subdistrict
            for (final districtName in districtList) {
              final subdistricts = ThailandAddressService.getSubdistricts(
                province.value,
                districtName,
              );
              if (subdistricts.contains(subdistrict.value)) {
                district.value = districtName;
                break;
              }
            }
          }

          if (district.value.isNotEmpty) {
            subdistrictList.value = ThailandAddressService.getSubdistricts(
              province.value,
              district.value,
            );
            zipCodeList.value = ThailandAddressService.getPostalCodes(
              province.value,
              district.value,
              subdistrict.value,
            );
          } else if (subdistrict.value.isNotEmpty) {
            // If we still don't have district but have subdistrict,
            // we need to populate the subdistrict list for display
            subdistrictList.value = [subdistrict.value];
          }
        }
      } else {
        // For non-Thailand addresses, use manual fields
        addressLine1.value = addr.address1?.toString() ?? '';
        addressLine2.value = addr.address2?.toString() ?? '';
        city.value = addr.city?.toString() ?? '';
        state.value = addr.state?.toString() ?? '';
        zipCode.value = addr.zipCode?.toString() ?? '';
      }
    }
  }

  void updateCountry(CountryCode countryCode) {
    country.value = countryCode.code ?? '';
    isThailand.value = country.value == _thailandCountryIsoCode;

    // Clear address fields when switching countries
    if (isThailand.value) {
      // Clear manual fields when switching to Thailand
      addressLine1.value = '';
      addressLine2.value = '';
      city.value = '';
      state.value = '';
      zipCode.value = '';
    } else {
      // Clear Thailand fields when switching to other countries
      province.value = '';
      district.value = '';
      subdistrict.value = '';
      thailandZipCode.value = '';
      districtList.clear();
      subdistrictList.clear();
      zipCodeList.clear();
    }
  }

  // Thailand dropdown update methods
  void updateProvince(String? province) {
    if (province == null || !isThailand.value) return;
    this.province.value = province;
    districtList.value = ThailandAddressService.getDistricts(province);
    subdistrictList.clear();
    zipCodeList.clear();
    district.value = '';
    subdistrict.value = '';
    thailandZipCode.value = '';
  }

  void updateDistrict(String? district) {
    if (district == null || !isThailand.value) return;
    this.district.value = district;
    subdistrictList.value =
        ThailandAddressService.getSubdistricts(province.value, district);
    zipCodeList.clear();
    subdistrict.value = '';
    thailandZipCode.value = '';
  }

  void updateSubdistrict(String? subdistrict) {
    if (subdistrict == null || !isThailand.value) return;
    this.subdistrict.value = subdistrict;
    zipCodeList.value = ThailandAddressService.getPostalCodes(
      province.value,
      district.value,
      subdistrict,
    );
    thailandZipCode.value = zipCodeList.isNotEmpty ? zipCodeList.first : '';
  }

  void updateZipCode(String? zip) {
    if (zip == null || !isThailand.value) return;
    thailandZipCode.value = zip;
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
      Address address;
      if (isThailand.value) {
        // For Thailand: use the structured address fields
        address = Address(
          country: country.value.isNotEmpty ? country.value : 'TH',
          city: subdistrict.value,
          state: province.value,
          zipCode: thailandZipCode.value,
          address1: addressLine1.value.isNotEmpty
              ? addressLine1.value
              : '${district.value}, ${subdistrict.value}',
          address2: addressLine2.value,
        );
      } else {
        // For non-Thailand: use the manual address fields
        address = Address(
          country: country.value.isNotEmpty ? country.value : 'TH',
          city: city.value,
          state: state.value,
          zipCode: zipCode.value,
          address1: addressLine1.value,
          address2: addressLine2.value,
        );
      }

      logger
        ..d('$user')
        ..d('${address.toJson()}');

      // Create UpdateUserInfo object with existing user data and new address
      // If any user field that required is null, provide a default fallback value
      final updateInfo = UpdateUserInfo(
        username: user.username as String,
        firstName: user.firstName as String? ?? 'Name',
        lastName: user.lastName as String? ?? 'Surname',
        email: user.email as String,
        phone: user.phone as String? ?? '0000000000',
        countryCode: user.countryCode as String? ?? '+66',
        gender: user.gender as String? ?? 'other',
        birthdate: user.birthdate is String
            ? DateTime.parse(user.birthdate as String)
            : (user.birthdate as DateTime? ??
                DateTime.parse('1970-01-01T00:00:00Z')),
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
