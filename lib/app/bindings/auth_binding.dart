import 'package:get/get.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/data/repositories/content_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<ContentRepository>(
        () => ContentRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<AuthController>(
        () => AuthController(authRepository: Get.find<AuthRepository>()),
      );
  }
}
