import 'dart:async';

import 'package:get/get.dart';

class OtpController extends GetxController {
  RxString otp = ''.obs;
  RxBool isResendEnabled = false.obs;
  RxInt timer = 15.obs;
  Timer? _countdownTimer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    isResendEnabled.value = false;
    timer.value = 15;
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timer.value > 0) {
        timer.value--;
      } else {
        isResendEnabled.value = true;
        _countdownTimer?.cancel();
      }
    });
  }

  void resendCode() {
    if (isResendEnabled.value) {
      // TODO(cotton): Implement resend logic
      startTimer();
    }
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    super.onClose();
  }
}
