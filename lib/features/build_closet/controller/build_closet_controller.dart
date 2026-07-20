import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juanortega_flutter/features/build_closet/screen/view_bg_removed_image.dart';
import 'package:local_rembg/local_rembg.dart';

class BuildClosetController extends GetxController {
  /// Reactive images ======================
  var ogImage = Rxn<XFile>();
  var bgRemovedImage = Rxn<XFile>();
  var isRemoving = false.obs;

  /// Byte data ===========================
  var bgRemovedImageBytes = Rxn<Uint8List>();
  Uint8List? originalImageBytes;

  /// og image and bg remove image show toggle==========
  RxBool showOgImage = false.obs;

  void toggleOgImage() {
    showOgImage.value = !showOgImage.value;
  }

  /// ============= image edit ===================
  RxDouble rotationAngle = 0.0.obs;
  RxBool isHorizontallyFlipped = false.obs;
  RxBool isVerticallyFlipped = false.obs;


  /// Image picker ========================
  final ImagePicker _picker = ImagePicker();

  Future<void> imagePick(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);

      if (pickedFile != null) {
        final Uint8List bytes = await pickedFile.readAsBytes();

        ogImage.value = pickedFile;
        originalImageBytes = bytes;

        await removeBackground();
      } else {
        if (kDebugMode) {
          print("No image selected");
        }
        Get.snackbar('Error', 'No image selected');
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error picking image: $e");
      }
      Get.snackbar('Error', 'Failed to pick image: $e');
    }
  }

  /// ====================== Bg remove =====================
  Future<void> removeBackground() async {
    if (ogImage.value == null) return;

    isRemoving.value = true;
    bgRemovedImageBytes.value = null;

    try {
      LocalRembgResultModel model = await LocalRembg.removeBackground(
        imagePath: ogImage.value!.path,
        cropTheImage: true,
      );

      if (model.imageBytes != null && model.imageBytes!.isNotEmpty) {

        bgRemovedImageBytes.value = Uint8List.fromList(model.imageBytes!);

        await Future.delayed(Duration(milliseconds: 100));
        Get.toNamed(ViewBgRemovedImage.routeName);
      } else {
        if (kDebugMode) {
          print("Background removal returned null or empty imageBytes");
        }
        Get.snackbar('Error', 'Background removal failed - no image data');
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error in local_rembg: $e");
      }
      Get.snackbar('Error', 'Background removal failed: $e');
    } finally {
      isRemoving.value = false;
    }
  }


  void rotateImage() {
      rotationAngle.value = (rotationAngle.value + 90) % 360;
  }

  void flipHorizontal() {
      isHorizontallyFlipped.value = !isHorizontallyFlipped.value;
  }

  void flipVertical() {
      isVerticallyFlipped.value = !isVerticallyFlipped.value;
  }

  void resetTransformations() {

      rotationAngle.value = 0.0;
      isHorizontallyFlipped.value = false;
      isVerticallyFlipped.value = false;

  }


}