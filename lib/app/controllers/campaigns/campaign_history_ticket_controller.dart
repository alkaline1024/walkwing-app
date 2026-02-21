import 'package:get/get.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_purchase_repository.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

class CampaignHistoryTicketController extends GetxController {
  CampaignHistoryTicketController({
    required CampaignPurchaseRepository purchaseRepository,
  }) : _purchaseRepository = purchaseRepository;

  final CampaignPurchaseRepository _purchaseRepository;

  final isLoading = false.obs;
  final errorMessage = RxnString();

  final ticketStatus = Rxn<PurchaseStatusResponse>();
  final campaign = Rxn<CampaignModel>();

  late final String userCampaignTicketId;
  late final DateTime purchasedDate;

  final otherPurchaseHistory = <TicketPurchaseHistoryItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initArguments();
    _buildMockHistory();
    fetchUserCampaignTicketById();
  }

  void _initArguments() {
    final args = Get.arguments;

    if (args is Map) {
      userCampaignTicketId =
          (args['userCampaignTicketId'] as String?)?.trim().isNotEmpty == true
              ? args['userCampaignTicketId'] as String
              : 'mock-uct-${DateTime.now().millisecondsSinceEpoch}';

      final incomingCampaign = args['campaign'];
      if (incomingCampaign is CampaignModel) {
        campaign.value = incomingCampaign;
      }

      final purchaseDateArg = args['purchaseDate'];
      if (purchaseDateArg is DateTime) {
        purchasedDate = purchaseDateArg;
        return;
      }
    } else if (args is String && args.trim().isNotEmpty) {
      userCampaignTicketId = args;
    } else {
      userCampaignTicketId =
          'mock-uct-${DateTime.now().millisecondsSinceEpoch}';
    }

    purchasedDate = DateTime.now().subtract(const Duration(days: 2));
  }

  Future<void> fetchUserCampaignTicketById() async {
    isLoading.value = true;
    errorMessage.value = null;

    final result = await _purchaseRepository.getPurchaseStatus(
      uctId: userCampaignTicketId,
    );

    switch (result) {
      case Ok():
        ticketStatus.value = result.value;
      case Error():
        errorMessage.value = result.error.toString();
        ticketStatus.value = _mockPurchaseStatus();
    }

    isLoading.value = false;
  }

  PurchaseStatusResponse _mockPurchaseStatus() {
    return PurchaseStatusResponse(
      ticketStatus: purchaseStatusResponseTicketStatusFromJson('active'),
      paymentStatus: purchaseStatusResponsePaymentStatusFromJson('success'),
    );
  }

  void _buildMockHistory() {
    final seed = userCampaignTicketId.hashCode.abs();
    otherPurchaseHistory.assignAll([
      TicketPurchaseHistoryItem(
        ticketId: '$userCampaignTicketId-01',
        campaignName: campaign.value?.name ?? 'Bangkok Temple Explorer',
        purchaseDate: DateTime.now().subtract(const Duration(days: 2)),
        amountText: '฿${350 + (seed % 4) * 50}',
        paymentMethod: (seed % 2 == 0) ? 'Credit Card' : 'PromptPay',
      ),
      TicketPurchaseHistoryItem(
        ticketId: '$userCampaignTicketId-02',
        campaignName: 'Chiang Mai Night Adventure',
        purchaseDate: DateTime.now().subtract(const Duration(days: 15)),
        amountText: '฿${300 + (seed % 3) * 80}',
        paymentMethod: 'Credit Card',
      ),
      TicketPurchaseHistoryItem(
        ticketId: '$userCampaignTicketId-03',
        campaignName: 'Phuket Coastal Walk',
        purchaseDate: DateTime.now().subtract(const Duration(days: 28)),
        amountText: '฿${420 + (seed % 2) * 60}',
        paymentMethod: 'PromptPay',
      ),
    ]);
  }

  String get ticketStatusText =>
      ticketStatus.value?.ticketStatus.value?.toUpperCase() ?? 'ACTIVE';

  String get paymentStatusText =>
      ticketStatus.value?.paymentStatus.value?.toUpperCase() ?? 'SUCCESS';
}

class TicketPurchaseHistoryItem {
  const TicketPurchaseHistoryItem({
    required this.ticketId,
    required this.campaignName,
    required this.purchaseDate,
    required this.amountText,
    required this.paymentMethod,
  });

  final String ticketId;
  final String campaignName;
  final DateTime purchaseDate;
  final String amountText;
  final String paymentMethod;
}
