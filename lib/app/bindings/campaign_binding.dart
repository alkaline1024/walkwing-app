import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_controller.dart';

class CampaignBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CampaignController>(CampaignController.new);
  }
}
