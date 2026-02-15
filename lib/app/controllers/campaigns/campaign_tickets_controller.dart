import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/campaign_purchase_model.dart';
import 'package:walkwing/app/data/repositories/campaign_purchase_repository.dart';
import 'package:walkwing/app/data/repositories/campaign_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart'
    as congrats;
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class CampaignTicketsController extends GetxController {
  CampaignTicketsController({
    required CampaignRepository campaignRepository,
    required CampaignPurchaseRepository purchaseRepository,
  })  : _campaignRepository = campaignRepository,
        _purchaseRepository = purchaseRepository;

  final CampaignRepository _campaignRepository;
  final CampaignPurchaseRepository _purchaseRepository;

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

  // Payment state
  final isLoadingProceedToPayment = false.obs;
  final purchaseState = PurchaseState.idle.obs;
  final paymentError = RxnString();

  Future<void> proceedToPayment() async {
    final purchase = await _createPurchase();
    if (purchase == null) {
      return;
    }

    final status = await _purchaseRepository.getPurchaseStatus(
        uctId: purchase.userCampaignTicketId);
    switch (status) {
      case Ok():
        print('Purchase status: ${status.value}');
      case Error():
        // ignore แล้วไปต่อ
        break;
    }

    final intent = await _createPaymentIntent(purchase.paymentTransactionId);
    if (intent == null) {
      return;
    }

    final isPaymentSuccessful = await _makePayment(
      publishableKey: intent.publishableKey,
      clientSecret: intent.clientSecret,
      customerId: intent.customerId,
      ephemeralKey: intent.ephemeralKeySecret,
    );
    if (!isPaymentSuccessful) {
      return;
    }

    await _pollPurchaseStatus(purchase.userCampaignTicketId);
  }

  Future<CreatePurchaseResponse?> _createPurchase() async {
    if (selectedTicket.value == null) {
      Get.snackbar('Error', 'Please select at least one ticket');
      return null;
    }
    if (isLoadingProceedToPayment.value) {
      return null;
    }

    isLoadingProceedToPayment.value = true;
    paymentError.value = null;

    final ticket = selectedTicket.value!;
    CreatePurchaseResponse? purchaseResponse;
    try {
      final idemKey = const Uuid().v4();
      final result = await _purchaseRepository.createPurchase(
        campaignId: campaign.id,
        campaignTicketId: ticket.id,
        idempotencyKey: idemKey,
      );
      switch (result) {
        case Ok():
          purchaseResponse = result.value;
          print('Purchase created successfully: ${result.value}');
        case Error():
          paymentError.value = result.error.toString();
          logger.e('Payment error: ${result.error}');
      }
    } catch (e) {
      paymentError.value = e.toString();
      logger.e('Error processing payment', error: e);
    } finally {
      isLoadingProceedToPayment.value = false;
    }

    if (paymentError.value != null) {
      print('Payment error: ${paymentError.value}');
      Get.snackbar('Payment Error', paymentError.value!);
      return null;
    }

    if (purchaseResponse == null) {
      print('Purchase response is null without error');
      Get.snackbar('Payment Error', 'Failed to create purchase.');
      return null;
    }

    return purchaseResponse;

    // await Get.toNamed(
    //   AppRoutes.PAYMENT,
    //   arguments: {
    //     'campaign': campaign,
    //     'ticket': ticket,
    //     'purchase': purchaseResponse,
    //     'subtotal': purchaseResponse.amount,
    //     'point_discount': 0, // TODO: point discount
    //     'carbon_point_discount': 0, // TODO: carbon point discount
    //     'total': purchaseResponse.amount,
    //   },
    // );
  }

  Future<CreateStripePaymentIntentResponse?> _createPaymentIntent(
      String transactionId) async {
    print('Creating payment intent for transaction ID: $transactionId');
    isLoadingProceedToPayment.value = true;
    try {
      final result =
          await _purchaseRepository.createStripeIntent(txId: transactionId);
      switch (result) {
        case Ok():
          print('Stripe intent created successfully: ${result.value}');
          return result.value;
        case Error():
          print('Error creating Stripe intent: ${result.error}');
          paymentError.value = result.error.toString();
          logger.e('Payment error: ${result.error}');
      }
    } catch (e) {
      paymentError.value = e.toString();
      logger.e('Error processing payment', error: e);
    } finally {
      isLoadingProceedToPayment.value = false;
    }
  }

  Future<bool> _makePayment({
    required String publishableKey,
    required String clientSecret,
    required String customerId,
    required String ephemeralKey,
  }) async {
    Stripe.publishableKey = publishableKey;
    await Stripe.instance.applySettings();

    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          merchantDisplayName: 'WalkWing',
          returnURL: 'walkwing://stripe-redirect',
          paymentIntentClientSecret: clientSecret,
          customerId: customerId,
          customerEphemeralKeySecret: ephemeralKey,
          style: ThemeMode.dark,
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      return true;
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Canceled) {
        // user กดปิด sheet
      } else {
        print('Stripe error: ${e.error.code} - ${e.error.message}');
      }
      paymentError.value = e.error.message;
    } catch (e) {
      paymentError.value = e.toString();
      print('Error initializing payment sheet: $e');
    }
    return false;
  }

  Future<void> _pollPurchaseStatus(String uctId) async {
    const maxAttempts = 10;
    const delay = Duration(seconds: 2);

    for (int i = 0; i < maxAttempts; i++) {
      final result = await _purchaseRepository.getPurchaseStatus(uctId: uctId);

      switch (result) {
        case Ok():
          final status = result.value;
          print('Purchase status: $status');

          if (status.ticketStatus ==
              PurchaseStatusResponseTicketStatus.active) {
            Get.toNamed(AppRoutes.BOOKING_SUCCESS, arguments: {
              'campaign': campaign,
              'ticket': selectedTicket.value,
              'purchaseStatus': status,
            });
            return;
          }

          if (status.paymentStatus ==
              PurchaseStatusResponsePaymentStatus.failed) {
            Get.snackbar('Payment Failed', 'Payment was not successful');
            return;
          }

        case Error():
          print('Error fetching purchase status: ${result.error}');
          // ignore แล้ว retry
          break;
      }

      await Future.delayed(delay);
    }

    Get.snackbar('Processing', 'Payment is still being confirmed');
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
