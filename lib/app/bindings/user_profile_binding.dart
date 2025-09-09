import 'package:get/get.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserProfileController>(
      () => UserProfileController(
        authController: Get.find<UsernameLoginController>(),
        userRepository: Get.find<UserRepository>(),
      ),
    );
  }
}
