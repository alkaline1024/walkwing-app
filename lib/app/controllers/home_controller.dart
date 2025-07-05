import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';

class HomeController extends GetxController {
  HomeController({
    required HealthController healthController,
  }) : _healthController = healthController;

  final HealthController _healthController;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _fetchHealthTotalSteps();
  }

  Future<void> _fetchHealthTotalSteps() async {
    await _healthController.fetchTotalSteps();
  }

  Future<void> test() async {
    final api = Walkwingapi.create();

    final response = await api.apiV1AuthSignInPost(
      body: const SignIn(username: 'user123', password: 'user'),
    );
    if (response.isSuccessful) {
      logger
        ..d(response.body?.accessToken)
        ..d('response.bodyBytes: ${response.bodyBytes}')
        ..d('response.bodyBytes: ${response.bodyOrThrow}')
        ..d('response.bodyBytes: ${response.bodyString}');
    }
  }
}
