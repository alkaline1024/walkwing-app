import 'package:get/get.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserProfileController>(
      () => UserProfileController(
        authController: Get.find<AuthController>(),
        userRepository: Get.find<UserRepository>(),
        walletRepository: Get.find<WalletRepository>(),
      ),
    );
  }
}
