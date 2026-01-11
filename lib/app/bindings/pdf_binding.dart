import 'package:get/get.dart';
import 'package:walkwing/app/controllers/pdf_from_url_controller.dart';

class PdfFromUrlBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PdfFromUrlController());
  }
}
