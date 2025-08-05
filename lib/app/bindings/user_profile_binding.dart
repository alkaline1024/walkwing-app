import 'package:get/get.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserProfileController>(UserProfileController.new);
  }
}
