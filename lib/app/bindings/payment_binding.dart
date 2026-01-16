import 'package:get/get.dart';
import 'package:walkwing/app/controllers/payment_controller.dart';

class PaymentBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentController>(PaymentController.new);
  }
}
