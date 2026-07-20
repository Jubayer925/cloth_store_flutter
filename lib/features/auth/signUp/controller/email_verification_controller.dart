import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class EmailVerificationController extends GetxController {
  var start = 50.obs;
  var canResend = false.obs;
  var isLoading = false.obs;
  var otpCode = ''.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    canResend.value = false;
    start.value = 50;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value == 0) {
        canResend.value = true;
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  void resendCode() async {
    if (canResend.value) {
      isLoading.value = true;

      // Simulate resend process
      await Future.delayed(const Duration(seconds: 10));

      isLoading.value = false;
      if (kDebugMode) {
        print("============== resend possible");
      }
      startTimer();
    }
  }

  void updateOtp(String code) {
    otpCode.value = code;
    if (kDebugMode) {
      print("Entered OTP: $code");
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
