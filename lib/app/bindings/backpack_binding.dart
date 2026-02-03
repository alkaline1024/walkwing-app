import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/data/repositories/backpack_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class BackpackBinding extends Bindings {
  @override
  void dependencies() {
    // Register backpack repository
    Get
      ..lazyPut<BackpackRepository>(
        () => BackpackRepository(
          apiClient: Get.find<ApiClient>(),
        ),
      )

      // Register backpack controllers
      ..lazyPut<BackpackController>(
        () => BackpackController(
          backpackRepository: Get.find<BackpackRepository>(),
          userRepository: Get.find<UserRepository>(),
        ),
      )
      ..put<UserProfileController>(
        UserProfileController(
          userRepository: Get.find<UserRepository>(),
          authController: Get.find<AuthController>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      );
  }
}
