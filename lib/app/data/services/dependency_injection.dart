import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:walkwing/app/controllers/main_controller.dart';
import 'package:walkwing/app/controllers/navigation_controller.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/data/repositories/backpack_repository.dart';
import 'package:walkwing/app/data/repositories/banner_repository.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/data/repositories/highlight_repository.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/data/services/api/auth_api_client.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';

class DependecyInjection {
  static Future<void> init() async {
    await GetStorage.init();

    Get
      ..put<GetStorageService>(GetStorageService())
      ..put(AuthApiClient())
      ..put(
        AuthRepository(
          authApiClient: Get.find(),
          getStorageService: Get.find(),
        ),
      )
      ..put(
        ApiClient(
          authenticator: ApiAuthenticator(Get.find()),
          interceptors: [AuthInterceptor(Get.find())],
        ),
      )
      ..put<UserRepository>(UserRepository(apiClient: Get.find()))
      ..put<WalletRepository>(WalletRepository(apiClient: Get.find()))
      ..put<BackpackRepository>(BackpackRepository(apiClient: Get.find()))
      ..put<BannerRepository>(BannerRepository(apiClient: Get.find()))
      ..put<HighlightRepository>(HighlightRepository(apiClient: Get.find()))
      ..put<HealthRepository>(HealthRepository(apiClient: Get.find()))
      ..put<NavigationController>(NavigationController())
      ..put<MainController>(MainController())
      ..put(
        AuthController(
          authRepository: Get.find(),
        ),
      );
  }
}
