import 'package:get/get.dart';
import 'package:walkwing/app/controllers/payment_controller.dart';
import 'package:walkwing/app/data/repositories/campaign_purchase_repository.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';

class PaymentBinding implements Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut<CampaignPurchaseRepository>(
        () => CampaignPurchaseRepository(apiClient: Get.find<ApiClient>()),
      )
      ..lazyPut(
        () => PaymentController(
          campaignPurchaseRepository: Get.find<CampaignPurchaseRepository>(),
        ),
      );
  }
}
