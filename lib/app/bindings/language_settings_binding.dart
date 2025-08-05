import 'package:get/get.dart';
import 'package:walkwing/app/controllers/language_settings_controller.dart';

class LanguageSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LanguageSettingsController>(LanguageSettingsController.new);
  }
}
