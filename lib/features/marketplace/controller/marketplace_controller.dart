import 'package:get/get.dart';

class MarketplaceController extends GetxController {

  var selectedCategory = "Tops".obs;
  var itemCount = 1.obs;

  var selectedSize = "".obs;

  void toggleCategory(String value) {
    selectedCategory.value = value;
  }

  void toggleSize(String value) {
    selectedSize.value = value;
  }

  void incrementItemCount() {
    itemCount++;
  }

  void decrementItemCount() {
    if (itemCount > 1) {
      itemCount--;
    }
  }


}