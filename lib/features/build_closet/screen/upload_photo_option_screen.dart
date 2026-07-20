import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/build_closet/controller/build_closet_controller.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_upload_photo/capture_camera_screen.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_upload_photo/chose_from_gallery.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_upload_photo/removing_alert_container.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';
import 'package:image_picker/image_picker.dart';

class UploadPhotoOptionScreen extends StatelessWidget {
  static const String routeName = '/upload_photo_option_screen';
  UploadPhotoOptionScreen({super.key});

  final BuildClosetController controller = Get.put(BuildClosetController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(
                      AppImages.blackBack,
                      height: 32.h,
                      width: 32.w,
                    ),
                  ),
                  Text(
                    "Add Clothes",
                    style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 32.h, width: 32.w),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              height: 1.h,
              color: Color(0xfff2f2f2),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(
                      () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "👚 Upload Photo Items",
                        style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textColor,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      /// ============== Camera ===============
                      CaptureCameraScreen(
                        onTap: () {
                          controller.imagePick(ImageSource.camera);
                        },
                      ),
                      SizedBox(height: 16.h),

                      /// =================== gallery ==========
                      ChoseFromGallery(
                        onTap: () {
                          controller.imagePick(ImageSource.gallery);
                        },
                      ),

                      // Show loading indicator when removing background
                      if (controller.isRemoving.value) ...[
                        SizedBox(height: 20.h),
                        Center(
                          child: Column(
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 10.h),
                              Text('Removing background...'),
                            ],
                          ),
                        ),
                      ],

                      Expanded(child: SizedBox()),

                      /// if image picked then show the removing container =========
                      controller.ogImage.value == null
                          ? SizedBox()
                          : RemovingAlertContainer(
                        onCross: () {
                          controller.ogImage.value = null;
                          controller.bgRemovedImageBytes.value = null;
                        },
                        image: controller.ogImage.value!.path,
                      ),
                      SizedBox(height: 50.h),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}