import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_controller.dart';
import 'package:walkwing/app/controllers/campaign_detail_controller.dart';
import 'package:walkwing/app/controllers/campaign_missions_controller.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_detail_page.dart';

class CampaignBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<CampaignController>(CampaignController.new)
      ..lazyPut<CampaignMissionsController>(
        () => CampaignMissionsController(
          Get.arguments as ActivityDetail,
        ),
      )
      ..lazyPut<CampaignDetailController>(
        () => CampaignDetailController(),
      );
  }
}
