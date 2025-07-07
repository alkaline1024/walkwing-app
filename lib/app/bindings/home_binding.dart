import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_coins_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..put<HomeController>(
        HomeController(
          healthController: Get.find<HealthController>(),
          userRepository: Get.find(),
        ),
      )
      ..lazyPut<MissedCoinsController>(() {
        final userRepository = Get.find<UserRepository>();
        final apiClient = Get.find<ApiClient>();
        return MissedCoinsController(
          userRepository: userRepository,
          api: apiClient.api,
        );
      });
  }
}
