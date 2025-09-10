import 'package:get/get.dart';
import 'package:walkwing/app/controllers/edit_address_controller.dart';

class EditAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditAddressController>(
      () => EditAddressController(
        userRepository: Get.find(),
      ),
    );
  }
}
