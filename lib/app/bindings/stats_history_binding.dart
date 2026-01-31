import 'package:get/get.dart';
import 'package:walkwing/app/controllers/stats_history_controller.dart';

class StatsHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StatsHistoryController>(
      () => StatsHistoryController(
        healthRepository: Get.find(),
        userRepository: Get.find(),
      ),
    );
  }
}
