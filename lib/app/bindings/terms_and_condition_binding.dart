import 'package:get/get.dart';
import 'package:walkwing/app/controllers/terms_and_condition_controller.dart';
import 'package:walkwing/app/data/repositories/content_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class TermsAndConditionBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<ContentRepository>(
        () => ContentRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<TermsAndConditionController>(
        () => TermsAndConditionController(
            contentRepository: Get.find<ContentRepository>()),
      );
  }
}
