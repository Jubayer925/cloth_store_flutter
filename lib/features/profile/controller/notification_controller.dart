

import 'package:get/get.dart';

class NotificationController extends GetxController {

  RxBool pushNotification = false.obs;

  void toggleOgImage() {
    pushNotification.value = !pushNotification.value;
  }


}