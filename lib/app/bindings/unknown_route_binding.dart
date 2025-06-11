import 'package:get/get.dart';
import 'package:walkwing/app/controllers/unknown_route_controller.dart';

class UnknownRouteBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UnknownRouteController>(UnknownRouteController.new);
    // Get.put<UnknownRouteController>(UnknownRouteController());
  }
}
