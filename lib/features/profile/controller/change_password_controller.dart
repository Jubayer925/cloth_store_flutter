import 'package:get/get.dart';

class ChangePassController extends GetxController {

  var isCurrentHidden = true.obs;
  var isNewHidden = true.obs;
  var isConfirmHidden = true.obs;

  void toggleCurrentVisibility() {
    isCurrentHidden.value = !isCurrentHidden.value;
  }

  void toggleNewVisibility() {
    isNewHidden.value = !isNewHidden.value;
  }

  void toggleConfirmVisibility() {
    isConfirmHidden.value = !isConfirmHidden.value;
  }

}