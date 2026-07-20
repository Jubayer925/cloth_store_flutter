

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController {

  RxString selectedGender = "Male".obs;

  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;
    }
  }

  void updateGender(String? value) {
    if (value != null) {
      selectedGender.value = value;
      if (kDebugMode) {
        print("Selected: $value");
      }
    }
  }
}