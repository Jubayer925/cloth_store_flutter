import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/common/widgets/custom_progress_bar.dart';
import 'package:juanortega_flutter/features/bottom_nav/screen/bottom_nav_bar.dart';
import 'package:juanortega_flutter/features/build_closet/screen/upload_photo_option_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../util/text_style/app_text_style.dart';

class AddClothOptionScreen extends StatelessWidget {
  static const String routeName = '/add_cloth_option_screen';
  const AddClothOptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SvgPicture.asset(AppImages.pinkStarCircle, height: 40.h, width: 40.w,),
              SizedBox(width: 82.w,)
            ],
          ),
          SvgPicture.asset(AppImages.greenTshirtCircle, height: 80.h, width: 80.w,),
          SizedBox(height: 12.h,),
          Text(
            "Build Your Smart Closet",
            style: AppTextStyle.style(
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textColor,
            ),
          ),
          SizedBox(height: 6.h,),
          Text(
            "Add 5–10 items of clothing to get personalized AI outfit suggestions for your style.",
            textAlign: TextAlign.center,
            style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff535353),
            ),
          ),
          SizedBox(height: 32.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Progress",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff535353),
                ),
              ),
              Text(
                "1/10 Clothes Added",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff535353),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h,),
          HomeProgressBar(completeValue: 1, mainValue: 10, height: 10.h,),
          SizedBox(height: 64.h,),
          CommonRectangleButton(title: "+ Add Clothes", onTap: () {
            Get.toNamed(UploadPhotoOptionScreen.routeName);
          }),
          SizedBox(height: 24.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  Get.toNamed(BottomNav.routeName);
                },
                child: Text(
                  "Skip For Now",
                  style: AppTextStyle.style(
                    decoration: TextDecoration.underline,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff535353),
                  ),
                ),
              ),
            ],
          )
        ],
      ),)),
    );
  }
}
