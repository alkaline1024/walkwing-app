import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';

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
}
