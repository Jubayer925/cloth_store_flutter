

import 'package:get/get.dart';

class OutfitController extends GetxController {

  var selectedCategory = "Daily Life".obs;

  void toggleCategory(String value) {
    selectedCategory.value = value;
  }


}