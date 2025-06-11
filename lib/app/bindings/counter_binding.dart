import 'package:get/get.dart';
import 'package:walkwing/app/controllers/counter_controller.dart';

class CounterBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CounterController>(CounterController.new);
  }
}
