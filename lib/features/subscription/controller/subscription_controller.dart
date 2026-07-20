


import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class SubscriptionController extends GetxController {

  RxString selectedPlan = "year".obs;

  void togglePlan(String value) {

    selectedPlan.value = value;
    if (kDebugMode) {
      print("========= selected plan is $selectedPlan");
    }
  }
}