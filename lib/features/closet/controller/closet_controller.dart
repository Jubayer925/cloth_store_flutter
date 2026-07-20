

import 'package:get/get.dart';

class ClosetController extends GetxController {

  var selectedCategory = "Tops".obs;

  void toggleCategory(String value) {
    selectedCategory.value = value;
  }


}