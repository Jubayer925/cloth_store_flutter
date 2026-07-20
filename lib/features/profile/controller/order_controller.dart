

import 'package:get/get.dart';

class OrderController extends GetxController {

  var selected = 'All'.obs;

  void toggleSelected(String value) {
    selected.value = value;

  }

}