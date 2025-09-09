import 'package:get/get.dart';
import 'package:walkwing/app/controllers/backpack_controller.dart';
import 'package:walkwing/app/data/repositories/backpack_repository.dart';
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

      // Register backpack controller
      ..lazyPut<BackpackController>(
        () => BackpackController(
          backpackRepository: Get.find<BackpackRepository>(),
        ),
      );
  }
}
