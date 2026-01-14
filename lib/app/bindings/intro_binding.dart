import 'package:get/get.dart';
import 'package:walkwing/app/controllers/intro_controller.dart';
import 'package:walkwing/app/data/repositories/content_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class IntroBinding extends Bindings {
  @override
  void dependencies() {
    // Register repositories
    Get
      ..lazyPut<ContentRepository>(
        () => ContentRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<IntroController>(
        () => IntroController(
          contentRepository: Get.find<ContentRepository>(),
        ),
      );
  }
}
