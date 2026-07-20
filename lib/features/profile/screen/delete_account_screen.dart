import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../common/button/common_rectangle_button.dart';
import '../../../util/text_style/app_text_style.dart';

class DeleteAccountScreen extends StatelessWidget {
  static const routeName = '/delete-account';

  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.redWarning, height: 88.h, width: 88.w,),
            SizedBox(height: 16.h,),
            Text(
              "Delete Your Account?",
              style: AppTextStyle.style(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.c25221F),
            ),
            SizedBox(height: 8.h,),
            Text(
              "Deleting your account will permanently remove your profile along with all closet data, including saved outfits, preferences, and activity history. Once deleted, your information cannot be recovered, and you will be signed out from all devices.",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff514E4C)),
            ),
            SizedBox(height: 60.h,),
            CommonRectangleButton(title: "Yes, Delete My Account", onTap: () {

            }, bgColor: Color(0xffFF3B30),),
            SizedBox(height: 16.h,),
            GestureDetector(
              onTap: () {
                Get.back();
              },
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
                      "Cancel",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor,
                      ),
                    ),
                  ],
                ),),
              ),
            )
          ],
        ),
      )),
    );
  }
}
