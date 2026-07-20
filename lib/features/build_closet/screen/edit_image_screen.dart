import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../controller/build_closet_controller.dart';

class EditImageScreen extends StatelessWidget {
  static const String routeName = '/edit_image_screen';
  EditImageScreen({super.key});

  final BuildClosetController controller = Get.find<BuildClosetController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
              children: [
      SizedBox(
        height: 60.h,
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            GestureDetector(
              onTap: () {
                controller.resetTransformations();
                Get.back();
              },
              child: SvgPicture.asset(
                AppImages.cancel,
                height: 34.h,
                width: 63.w,
              ),
            ),
            Row(
              children: [
                SvgPicture.asset(
                  AppImages.undo,
                  height: 34.h,
                  width: 34.w,
                ),
                SizedBox(
                  width: 16.h,
                ),
                SvgPicture.asset(
                  AppImages.redo,
                  height: 34.h,
                  width: 34.w,
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset(
                AppImages.done,
                height: 34.h,
                width: 63.w,
              ),
            ),
          ],
        ),
      ),
      SizedBox(
        height: 14.h,
      ),
      Container(
        height: 1.h,
        width: double.infinity,
        color: Color(0xfff2f2f2),
      ),
      Expanded(
          child: Container(
        decoration: BoxDecoration(color: Color(0xfff9fafb)),
        child: Center(
          child: Obx(() => Transform.rotate(
            angle: controller.rotationAngle * 3.1415926535 / 180,
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(controller.isHorizontallyFlipped.value == true ? 3.1415926535 : 0),
              child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.rotationX(controller.isVerticallyFlipped.value == true ? 3.1415926535 : 0),
                  child: Image.memory(
                    controller.bgRemovedImageBytes.value!,
                    height: 310.h,
                    width: 310.w,
                    fit: BoxFit.contain,
                  )
              ),
            ),
          )),
        ),
      )),
      Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFEDEDED),
              blurRadius: 28,
              offset: const Offset(0, -3),
              spreadRadius: 0,
            ),
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding:
              EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: GestureDetector(
                      onTap: () {
                        controller.rotateImage();
                      },
                      child: SvgPicture.asset(
                        AppImages.rotate,
                        height: 60.h,
                        width: double.infinity,
                      ))),
              SizedBox(
                width: 12.w,
              ),
              Expanded(
                  child: GestureDetector(
                onTap: () {
                  controller.flipHorizontal();
                },
                child: SvgPicture.asset(
                  AppImages.hFlip,
                  height: 60.h,
                  width: double.infinity,
                ),
              )),
              SizedBox(
                width: 12.w,
              ),
              Expanded(
                  child: GestureDetector(
                onTap: () {
                  controller.flipVertical();
                },
                child: SvgPicture.asset(
                  AppImages.vFlip,
                  height: 60.h,
                  width: double.infinity,
                ),
              )),
              SizedBox(
                width: 12.w,
              ),
              Expanded(
                  child: GestureDetector(
                onTap: () {
                  controller.resetTransformations();
                },
                child: SvgPicture.asset(
                  AppImages.reset,
                  height: 60.h,
                  width: double.infinity,
                ),
              )),
            ],
          ),
        ),
      )
              ],
            ),
    );
  }
}
