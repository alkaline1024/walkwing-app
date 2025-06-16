import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/repositories/username_auth_repository.dart';
import 'package:walkwing/app/data/services/api/auth_api_client.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';

class UsernameLoginBinding implements Bindings {
  @override
  void dependencies() {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:8080/api/v1'));
    Get
      ..lazyPut(() => AuthApiClient(httpClient: dio))
      ..lazyPut(
        () => UsernameAuthRepository(
          authApiClient: Get.find(),
          getStorageService: GetStorageService(),
        ),
      )
      ..lazyPut(
        () => UsernameLoginController(
          usernameAuthRepository: Get.find(),
        ),
      );
  }
}
