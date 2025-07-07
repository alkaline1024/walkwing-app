import 'package:get/get.dart';
import 'package:walkwing/app/controllers/history_controller.dart';

class HistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HistoryController>(HistoryController.new);
  }
}
