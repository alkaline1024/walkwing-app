import 'package:get/get.dart';
import 'package:walkwing/app/controllers/home_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new);
    // Get.put<HomeController>(HomeController());
  }
}
