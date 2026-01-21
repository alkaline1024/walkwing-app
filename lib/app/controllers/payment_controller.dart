import 'dart:async';
import 'package:get/get.dart';
import 'package:walkwing/app/routes/app_routes.dart';

enum PaymentStatus { pending, checking, completed }

enum PaymentMethod { card, qr }

class PaymentController extends GetxController {
  /// ==== INPUT FROM PREVIOUS PAGE ====
  late final Map<String, dynamic> paymentData;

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
