import 'package:get/get.dart';

class ManualOutfitController extends GetxController {
  var selectedCategory = "Tops".obs;
  var outFitBgColor = "".obs;
  var selectedItems = <String, Map<String, dynamic>>{}.obs;

  void toggleCategory(String value) {
    selectedCategory.value = value;
  }

  void toggleItemSelection(Map<String, dynamic> item, int index) {
    String type = item['type'];
    String itemKey = '$type-$index'; // Unique key for each item

    if (selectedItems.containsKey(type)) {
      // If already selected, deselect it
      if (selectedItems[type]?['key'] == itemKey) {
        selectedItems.remove(type);
      } else {
        // Select new item from same category
        selectedItems[type] = {
          'key': itemKey,
          'name': item['name'],
          'image': item['image'],
          'type': item['type'],
          'index': index,
        };
      }
    } else {
      // Select new item
      selectedItems[type] = {
        'key': itemKey,
        'name': item['name'],
        'image': item['image'],
        'type': item['type'],
        'index': index,
      };
    }
  }

  void removeSelectedItem(String type) {
    selectedItems.remove(type);
  }

  bool isItemSelected(Map<String, dynamic> item, int index) {
    String type = item['type'];
    String itemKey = '$type-$index';
    return selectedItems[type]?['key'] == itemKey;
  }

  List<Map<String, dynamic>> getSelectedItemsList() {
    return selectedItems.values.toList();
  }

  int get totalSelectedItems => selectedItems.length;
}