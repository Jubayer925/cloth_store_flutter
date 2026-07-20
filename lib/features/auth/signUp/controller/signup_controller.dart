import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class SignUpaController extends GetxController {
  RxString selectedGender = "Male".obs;
  RxBool isChecked = false.obs;




  void updateGender(String? value) {
    if (value != null) {
      selectedGender.value = value;
      if (kDebugMode) {
        print("Selected: $value");
      }
    }
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }
}