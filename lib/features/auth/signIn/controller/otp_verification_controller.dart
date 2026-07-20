import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class OtpVerificationController extends GetxController {
  var start = 30.obs;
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
    start.value = 30;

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
