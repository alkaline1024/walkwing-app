import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:walkwing/app/controllers/main_controller.dart';
import 'package:walkwing/app/controllers/navigation_controller.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';

class DependecyInjection {
  static Future<void> init() async {
    await GetStorage.init();

    Get
      ..put<NavigationController>(NavigationController())
      ..put<MainController>(MainController())
      ..put<GetStorageService>(GetStorageService());
  }
}
