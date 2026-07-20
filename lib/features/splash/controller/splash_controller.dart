

import 'dart:async';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/onboarding/screen/onboarding_screen.dart';

class SplashController extends GetxController {

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
     log("Timer is calling ....................");
    _timer = Timer(Duration(seconds: 2), () async {
      Get.offAllNamed(OnboardingScreen.routeName);

    });
  }


  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}