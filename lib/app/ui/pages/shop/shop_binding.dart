import 'package:get/get.dart';
import 'package:walkwing/app/ui/pages/shop/shop_controller.dart';

class ShopBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShopController>(ShopController.new);
  }
}
