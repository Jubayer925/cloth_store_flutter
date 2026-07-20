import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/notification/screen/notification_screen.dart';
import 'package:juanortega_flutter/features/subscription/screen/subscription_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../util/text_style/app_text_style.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.h,
      width: double.infinity,
      color: AppColors.primaryColor,
      child: Column(
        children: [
          Expanded(child: SizedBox()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        AppImages.demoPhoto,
                        height: 44.h,
                        width: 44.w,
                      ),
                    ),
                    SizedBox(
                      width: 8.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello Albert!",
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.whiteColor,
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Text(
                          "Welcome to My Closet AI",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                Row(
                  children: [
                    GestureDetector(
                        onTap: () {
                          Get.toNamed(SubscriptionScreen.routeName);
                        },
                        child: SvgPicture.asset(
                          AppImages.proIcon,
                          height: 36.h,
                          width: 36.w,
                        )),
                    SizedBox(width: 12.w,),
                    GestureDetector(
                        onTap: () {
                          Get.toNamed(NotificationScreen.routeName);
                        },
                        child: SvgPicture.asset(
                          AppImages.notificationIcon,
                          height: 36.h,
                          width: 36.w,
                        ))
                  ],
                )
              ],
            ),
          ),
          SizedBox(
            height: 16.h,
          )
        ],
      ),
    );
  }
}
