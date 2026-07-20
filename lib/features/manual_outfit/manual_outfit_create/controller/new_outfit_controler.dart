

import 'dart:ui';

import 'package:get/get.dart';

class NewOutfitController extends GetxController {

  var selectedColorName = "".obs;
  var selectedSeason = "".obs;
  var selectedOccasion = "Daily Life".obs;
  var selectedOccasionsValue = <String>[].obs;
  Rx<Color>  selectedColor = Color(0x00000000).obs;


  void toggleOccasion(String value) {
    selectedOccasion.value = value;
  }

  void toggleOccasionValue(String value) {
    if (selectedOccasionsValue.contains(value)) {
      selectedOccasionsValue.remove(value);
    } else {
      selectedOccasionsValue.add(value);
    }
  }


  var isWhiteExpanded = true.obs;
  void toggleWhiteExpanded() {
    isWhiteExpanded.value = !isWhiteExpanded.value;
  }

  var isBlackExpanded = false.obs;
  void toggleBlackExpanded() {
    isBlackExpanded.value = !isBlackExpanded.value;
  }

  var isRedExpanded = false.obs;
  void toggleRedExpanded() {
    isRedExpanded.value = !isRedExpanded.value;
  }

  var isOrangeExpanded = false.obs;
  void toggleOrangeExpanded() {
    isOrangeExpanded.value = !isOrangeExpanded.value;
  }

  var isGreenExpanded = false.obs;
  void toggleGreenExpanded() {
    isGreenExpanded.value = !isGreenExpanded.value;
  }

  var isBlueExpanded = false.obs;
  void toggleBlueExpanded() {
    isBlueExpanded.value = !isBlueExpanded.value;
  }

  var isPurpleExpanded = false.obs;
  void togglePurpleExpanded() {
    isPurpleExpanded.value = !isPurpleExpanded.value;
  }

  var isBrownExpanded = false.obs;
  void toggleBrownExpanded() {
    isBrownExpanded.value = !isBrownExpanded.value;
  }

}