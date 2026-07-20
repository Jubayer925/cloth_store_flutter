import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/build_closet/controller/build_closet_controller.dart';
import 'package:juanortega_flutter/features/build_closet/screen/edit_image_screen.dart';
import 'package:juanortega_flutter/features/build_closet/screen/tag_clothing_item_screen.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';

class ViewBgRemovedImage extends StatelessWidget {
  static const String routeName = '/view_bg_removed_image';
   ViewBgRemovedImage({super.key});

  final BuildClosetController controller = Get.find<BuildClosetController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                  child: SvgPicture.asset(AppImages.blackBack, height: 32.h, width: 32.w,),
                onTap: () {
                  Get.back();
                },
              ),
              Text(
                "Edit Photo",
                style: AppTextStyle.style(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 32.h, width: 32.w,)
            ],
          ),),
          SizedBox(height: 16.h,),
          SizedBox(
            height: 375.h,
            width: double.infinity,
            child: Stack(
              children: [
                Container(
                    height: 375.h,
                    width: double.infinity,
                    color: Color(0xfff9fafb),
                  clipBehavior: Clip.none,
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: Obx(() => Transform.rotate(
                        angle: controller.rotationAngle * 3.1415926535 / 180,
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(controller.isHorizontallyFlipped.value == true ? 3.1415926535 : 0),
                          child: Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.rotationX(controller.isVerticallyFlipped.value == true ? 3.1415926535 : 0),
                              child: controller.bgRemovedImageBytes.value != null
                                  ? controller.showOgImage.value == false? Image.memory(
                                controller.bgRemovedImageBytes.value!,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.contain,
                              ) : Image.file(
                                File(controller.ogImage.value!.path),
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.contain,
                              ) : const Center(child: Text("No removed image"))
                          ),
                        ),
                      )),
                    ),

                ),
                Positioned(bottom: 32, right: 16,child: GestureDetector(
                  onTap: () {
                    Get.toNamed(EditImageScreen.routeName);
                  },
                    child: SvgPicture.asset(AppImages.penEdit, height: 44.h, width: 44.w,)),
                )
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "View Original Background",
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: 4.h,),
                    Text(
                      "Switch to original background view.",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff767676),
                      ),
                    ),
                  ],
                )),
                Obx(() => CupertinoSwitch(
                  value: controller.showOgImage.value,
                  activeTrackColor: AppColors.primaryColor,
                  inactiveTrackColor: Color(0xfff2f2f2),
                  onChanged: (bool value) {
                    controller.toggleOgImage();
                  },
                ),)
              ],
            ),
          ),
          SizedBox(height: 40.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CommonRectangleButton(title: "Continue", onTap: () {
              Get.toNamed(TagClothingScreen.routeName);
            }),
          ),
          SizedBox(height: 16.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 52.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(width: 1.w, color: Color(0xffE5E5E5))
                ),
                child: Padding(padding: EdgeInsets.all(16), child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Retake / Re-upload",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor,
                      ),
                    ),
                  ],
                ),),
              ),
            ),
          )

        ],
      )),
    );
  }
}
