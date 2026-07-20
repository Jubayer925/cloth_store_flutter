import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/subscription_controller.dart';
import '../widget/chose_plan_widget.dart';
import '../widget/premium_features.dart';

class SubscriptionScreen extends StatelessWidget {
  static const routeName = '/SubscriptionScreen';

   SubscriptionScreen({super.key});
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
        children: [
          SizedBox(height: 16.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                  child: SvgPicture.asset(AppImages.crossSvg, height: 24.h, width: 24.w,)),
              Container(
                height: 31.h,
                width: 77.w,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(37),
                  border: Border.all(width: 1, color: Color(0xffDFE3E8))
                ),
                child: Center(
                  child: Text(
                    "Restore",
                    style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff454F5B),)
                  ),
                ),
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  children: [
                    SvgPicture.asset(AppImages.subscriptionLogo, height: 94.h, width: 94.w,),
                    SizedBox(height: 16.h,),
                    Text(
                      "Upgrade Your Experience",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.style(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff454F5B),
                      )
                    ),
                    SizedBox(height: 6.h,),
                    Text(
                        "Unlock unlimited AI styling & premium features.",
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff454F5B),
                        )
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: 30.h,),
          Features(),
          SizedBox(height: 32.h,),
          ChosePlansWidget(subscriptionController: subscriptionController),
          SizedBox(height: 32.h,),
          CommonRectangleButton(title: "Continue", onTap: () {})

        ],
      ),)),
    );
  }
}

