import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_coins_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..put<HomeController>(
        HomeController(
          healthController: Get.find<HealthController>(),
          userRepository: Get.find<UserRepository>(),
          walletRepository: Get.find<WalletRepository>(),
        ),
      )
      ..lazyPut<MissedCoinsController>(() {
        final userRepository = Get.find<UserRepository>();
        final walletRepository = Get.find<WalletRepository>();
        final apiClient = Get.find<ApiClient>();
        final healthController = Get.find<HealthController>();
        return MissedCoinsController(
          userRepository: userRepository,
          walletRepository: walletRepository,
          api: apiClient.api,
          healthController: healthController,
        );
      });
  }
}
