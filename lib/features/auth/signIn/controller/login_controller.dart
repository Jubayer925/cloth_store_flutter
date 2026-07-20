import 'package:get/get.dart';

class LogInController extends GetxController {
  RxBool isChecked = false.obs;
  var isPasswordHidden = true.obs;


  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
}