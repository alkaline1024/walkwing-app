import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/controllers/main_controller.dart';
import 'package:walkwing/app/controllers/navigation_controller.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/data/services/api/auth_api_client.dart';
import 'package:walkwing/app/data/services/dio_service.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';

class DependecyInjection {
  static Future<void> init() async {
    await GetStorage.init();

    Get
      ..put<GetStorageService>(GetStorageService())
      ..put<DioService>(DioService())
      ..put<NavigationController>(NavigationController())
      ..put<MainController>(MainController())
      ..put<HealthController>(HealthController())
      ..put(AuthApiClient(httpClient: Get.find<DioService>().client))
      ..put(
        AuthRepository(
          authApiClient: Get.find(),
          getStorageService: Get.find(),
          dioService: Get.find(),
        ),
      )
      ..put(
        UsernameLoginController(
          authRepository: Get.find(),
        ),
      );
  }
}
