import 'dart:async';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/repositories/campaign_purchase_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';

enum PaymentStatus { pending, checking, completed }

enum PaymentMethod { card, qr }

class PaymentController extends GetxController {
  PaymentController({
    required CampaignPurchaseRepository campaignPurchaseRepository,
  }) : _campaignPurchaseRepository = campaignPurchaseRepository;
  final CampaignPurchaseRepository _campaignPurchaseRepository;

  /// ==== INPUT FROM PREVIOUS PAGE ====
  /// {
  //   'campaign': campaign,
  //   'ticket': ticket,
  //   'purchase': purchaseResponse,
  //   'subtotal': purchaseResponse.amount,
  //   'point_discount': 0, // TODO: point discount
  //   'carbon_point_discount': 0, // TODO: carbon point discount
  //   'total': purchaseResponse.amount,
  // }
  late final Map<String, dynamic> paymentData;
  late final campaign = paymentData['campaign'] as CampaignModel;
  late final ticket = paymentData['ticket'] as CampaignTicketModel;
  late final purchase = paymentData['purchase'] as CreatePurchaseResponse;

  late final subtotal = paymentData['subtotal'] as num;
  late final pointDiscount = paymentData['point_discount'] as num;
  late final carbonPointDiscount = paymentData['carbon_point_discount'] as num;
  late final total = paymentData['total'] as num;

  /// ==== STATE ====
  final timeLeft = 900.obs; // 15 min
  final status = PaymentStatus.pending.obs;
  final method = PaymentMethod.card.obs;

  /// Card form
  final cardNumber = ''.obs;
  final cardHolder = ''.obs;
  final expiryDate = ''.obs;
  final cvv = ''.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    paymentData = Get.arguments as Map<String, dynamic>;
    _startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft.value <= 1) {
        t.cancel();
        timeLeft.value = 0;
      } else {
        timeLeft.value--;
      }
    });
  }

  String get formattedTime {
    final m = timeLeft.value ~/ 60;
    final s = timeLeft.value % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  /// ==== UI HELPERS ====
  bool get isCardValid =>
      cardNumber.isNotEmpty &&
      cardHolder.isNotEmpty &&
      expiryDate.isNotEmpty &&
      cvv.isNotEmpty;

  /// ==== PAYMENT FLOW ====

  Future<void> initPayment() async {
    final stripeResponse = await createStripeIntent();
    if (stripeResponse == null) {
      Get.snackbar('Error', 'Failed to create Stripe Payment Intent');
      return;
    }
    final publishableKey = stripeResponse.publishableKey;
    final customerId = stripeResponse.customerId;
    final ephKey = stripeResponse.ephemeralKeySecret;
    final clientSecret = stripeResponse.clientSecret;
    // await Stripe.instance.initPaymentSheet(
    //   paymentSheetParameters: SetupPaymentSheetParameters(
    //     merchantDisplayName: 'WalkWing',
    //     paymentIntentClientSecret: clientSecret,
    //     customerId: customerId,
    //     customerEphemeralKeySecret: ephKey,
    //     returnURL: 'flutterstripe://redirect',
    //   ),
    // );
  }

  Future<CreateStripePaymentIntentResponse?> createStripeIntent() async {
    // isLoadingMissions.value = true;
    try {
      final result = await _campaignPurchaseRepository.createStripeIntent(
          txId: purchase.paymentTransactionId);
      switch (result) {
        case Ok():
          return result.value;
        case Error():
          // Handle error if needed
          break;
      }
    } finally {
      // isLoadingMissions.value = false;
    }
  }

  Future<void> submitPayment() async {
    status.value = PaymentStatus.checking;

    if (method.value == PaymentMethod.card) {
      await _payByCard();
    } else {
      await _checkQrPayment();
    }
  }

  /// ==== 2C2P : CARD ====
  Future<void> _payByCard() async {
    try {
      // TODO: call backend -> 2C2P Card API
      // await paymentService.payWithCard(...)

      await Future.delayed(const Duration(seconds: 2));

      _completePayment();
    } catch (e) {
      status.value = PaymentStatus.pending;
      Get.snackbar('Payment Failed', e.toString());
    }
  }

  /// ==== 2C2P : QR / PROMPTPAY ====
  Future<void> _checkQrPayment() async {
    try {
      // TODO: poll backend -> check transaction status
      // await paymentService.checkPaymentStatus()

      await Future.delayed(const Duration(seconds: 2));

      _completePayment();
    } catch (e) {
      status.value = PaymentStatus.pending;
      Get.snackbar('Payment Failed', e.toString());
    }
  }

  void _completePayment() {
    status.value = PaymentStatus.completed;

    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(AppRoutes.BOOKING_SUCCESS,
          arguments: {'paymentData': paymentData});
    });
  }
}
