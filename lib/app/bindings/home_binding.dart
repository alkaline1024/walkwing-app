import 'package:get/get.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/data/repositories/banner_repository.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..put<HomeController>(
        HomeController(
          userRepository: Get.find<UserRepository>(),
          walletRepository: Get.find<WalletRepository>(),
          healthRepository: Get.find<HealthRepository>(),
          bannerRepository: Get.find<BannerRepository>(),
        ),
      )
      ..lazyPut<MissedPointsController>(
        () => MissedPointsController(
          userRepository: Get.find<UserRepository>(),
          healthRepository: Get.find<HealthRepository>(),
        ),
      );
  }
}
