import 'package:country_code_picker/country_code_picker.dart';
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

  Future<void> saveAddressInfo() async {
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
      final updateInfo = UpdateUserInfo(
        username: (user.username as String?) ?? '',
        email: (user.email as String?) ?? '',
        phone: (user.phone as String?) ?? '',
        countryCode: (user.countryCode as String?) ?? '',
        firstName: (user.firstName as String?) ?? '',
        lastName: (user.lastName as String?) ?? '',
        gender: (user.gender as String?) ?? '',
        birthdate: user.birthdate != null
            ? DateTime.parse(user.birthdate.toString())
            : DateTime.now(),
        address: address,
      );

      final result = await _userRepository.updateUser(updateInfo);

      switch (result) {
        case Ok():
          Get.back(result: true);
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
