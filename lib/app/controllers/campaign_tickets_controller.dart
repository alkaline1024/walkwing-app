import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_detail_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart'
    as congrats;
import 'package:walkwing/app/utils/result.dart';

class CampaignTicketsController extends GetxController {
  CampaignTicketsController({
    required CampaignRepository campaignRepository,
  }) : _campaignRepository = campaignRepository;
  final CampaignRepository _campaignRepository;

  final CampaignModel campaign = Get.arguments as CampaignModel;

  final RxBool isLoadingTickets = false.obs;
  final tickets = Rx<List<CampaignTicketModel>>([]);

  final selectedTicket = Rx<CampaignTicketModel?>(null);
  final selectedPointDiscount = Rx<CampaignTicketPointDiscount?>(null);
  final selectedCarbonPointDiscount =
      Rx<CampaignTicketCarbonPointDiscount?>(null);

  int get totalDiscount {
    int discount = 0;
    if (selectedPointDiscount.value != null) {
      discount += selectedPointDiscount.value!.discountAmount ?? 0;
    }
    if (selectedCarbonPointDiscount.value != null) {
      discount += selectedCarbonPointDiscount.value!.discountAmount ?? 0;
    }
    return discount;
  }

  int get finalAmount {
    if (selectedTicket.value == null) {
      return 0;
    }
    final ticketPrice = selectedTicket.value!.salePrice;
    final discount = totalDiscount;
    final amount = ticketPrice - discount;
    return amount < 0 ? 0 : amount;
  }

  void toggleTicket(CampaignTicketModel? ticket) {
    selectedPointDiscount.value = null;
    selectedCarbonPointDiscount.value = null;
    if (selectedTicket.value == ticket) {
      selectedTicket.value = null;
      return;
    }
    selectedTicket.value = ticket;
  }

  void togglePointDiscount(CampaignTicketPointDiscount? pointDiscount) {
    if (selectedPointDiscount.value == pointDiscount) {
      selectedPointDiscount.value = null;
      return;
    }
    selectedPointDiscount.value = pointDiscount;
  }

  void toggleCarbonPointDiscount(
      CampaignTicketCarbonPointDiscount? carbonPointDiscount) {
    if (selectedCarbonPointDiscount.value == carbonPointDiscount) {
      selectedCarbonPointDiscount.value = null;
      return;
    }
    selectedCarbonPointDiscount.value = carbonPointDiscount;
  }

  void proceedToPayment() {
    if (selectedTicket.value == null) {
      Get.snackbar('Error', 'Please select at least one ticket');
      return;
    }
    final ticket = selectedTicket.value!;
    Get.toNamed(
      AppRoutes.PAYMENT,
      arguments: {
        'campaign': campaign,
        'ticket': ticket,
        'subtotal': ticket.salePrice,
        'point_discount': 0,
        'carbon_point_discount': 0,
        'total': ticket.salePrice,
      },
    );
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    await _fetchCampaignTickets();
  }

  Future<void> _fetchCampaignTickets() async {
    isLoadingTickets.value = true;
    try {
      final result = await _campaignRepository.getCampaignTickets(
        campaign.id,
      );
      switch (result) {
        case Ok():
          tickets.value =
              result.value.map(CampaignTicketModel.fromApiModel).toList();
        case Error():
          // Handle error if needed
          break;
      }
    } finally {
      isLoadingTickets.value = false;
    }
  }
}

enum MissionViewMode { card, list }
