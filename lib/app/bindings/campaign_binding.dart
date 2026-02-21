import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_history_ticket_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_tickets_controller.dart';
import 'package:walkwing/app/controllers/campaigns/question_mission_controller.dart';
import 'package:walkwing/app/controllers/campaigns/scan_qr_mission_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_purchase_repository.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/data/services/location_service.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

class CampaignBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<CampaignRepository>(
        () => CampaignRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut<CampaignController>(
        () => CampaignController(
            campaignRepository: Get.find<CampaignRepository>()),
      )
      ..lazyPut<CampaignDetailController>(
        () => CampaignDetailController(
          campaignRepository: Get.find<CampaignRepository>(),
        ),
      )
      ..lazyPut<CampaignMissionsController>(
        () => CampaignMissionsController(
          campaignRepository: Get.find<CampaignRepository>(),
        ),
      )
      ..lazyPut<LocationService>(LocationService.new)
      ..lazyPut<ScanQrMissionController>(
        () => ScanQrMissionController(
          locationService: Get.find<LocationService>(),
          campaignRepository: Get.find<CampaignRepository>(),
        ),
      )
      ..lazyPut<QuestionMissionController>(
        () => QuestionMissionController(
          campaignRepository: Get.find<CampaignRepository>(),
        ),
      )
      ..lazyPut<CampaignTicketsController>(
        () => CampaignTicketsController(
          campaignRepository: Get.find<CampaignRepository>(),
          purchaseRepository: Get.find<CampaignPurchaseRepository>(),
        ),
      )
      ..lazyPut<CampaignHistoryTicketController>(
        () => CampaignHistoryTicketController(
          purchaseRepository: Get.find<CampaignPurchaseRepository>(),
        ),
      )
      ..lazyPut<CampaignPurchaseRepository>(
        () => CampaignPurchaseRepository(
          apiClient: Get.find<ApiClient>(),
        ),
      );
  }
}
