import 'dart:convert';

import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/data/models/error_response_model.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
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
    final api = ApiClient().api;
    // final api = Walkwingapi.create(baseUrl: Uri.parse('http://localhost:8080'));
    final me = await api.apiV1AuthMeGet();
    logger
      ..d(me.body)
      ..d(
        ErrorResponseModel.fromJson(
          json.decode(me.bodyString) as Map<String, dynamic>,
        ),
      );
    // final response = await api.apiV1AuthSignInPost(
    //   body: const SignIn(username: 'user123', password: 'user'),
    // );

    // logger.d(response);
    // if (response.isSuccessful) {
    //   logger
    //     ..d(response.body?.accessToken)
    //     ..d('response.bodyBytes: ${response.bodyBytes}')
    //     ..d('response.bodyBytes: ${response.bodyOrThrow}')
    //     ..d('response.bodyBytes: ${response.bodyString}');
    // }
  }
}
