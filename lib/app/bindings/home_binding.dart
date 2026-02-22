import 'package:get/get.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/data/repositories/activity_repository.dart';
import 'package:walkwing/app/data/repositories/banner_repository.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/highlight_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get
      // Register MissedPointsController first so it can be injected into HomeController
      ..lazyPut<MissedPointsController>(
        () => MissedPointsController(
          userRepository: Get.find<UserRepository>(),
          healthRepository: Get.find<HealthRepository>(),
          getStorageService: Get.find<GetStorageService>(),
        ),
      )
      ..lazyPut<ActivityRepository>(
        () => ActivityRepository(apiClient: Get.find()),
      )
      ..put<HomeController>(
        HomeController(
          userRepository: Get.find<UserRepository>(),
          walletRepository: Get.find<WalletRepository>(),
          healthRepository: Get.find<HealthRepository>(),
          bannerRepository: Get.find<BannerRepository>(),
          highlightRepository: Get.find<HighlightRepository>(),
          activityRepository: Get.find<ActivityRepository>(),
          missedPointsController: Get.find<MissedPointsController>(),
        ),
      )
      // Register UserProfileController for MenuModal
      ..lazyPut<UserProfileController>(
        () => UserProfileController(
          authController: Get.find<AuthController>(),
          userRepository: Get.find<UserRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      );
  }
}
