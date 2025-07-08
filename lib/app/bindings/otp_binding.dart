import 'package:get/get.dart';
import 'package:walkwing/app/controllers/otp_controller.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpController>(OtpController.new);
  }
}
