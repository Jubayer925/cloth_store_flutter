import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/subscription_controller.dart';


class ChosePlansWidget extends StatelessWidget {
  const ChosePlansWidget({
    super.key,
    required this.subscriptionController,
  });

  final SubscriptionController subscriptionController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Obx(() => GestureDetector(
              onTap: () {
                subscriptionController.togglePlan("month");
              },
              child: Container(
                height: 127.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(width: 1.4, color: subscriptionController.selectedPlan.value == "month"? AppColors.primaryColor : Color(0xfff0f0f0)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "1 month",
                        maxLines: 2,
                        style: AppTextStyle.style(
                          color: Color(0xff454F5B),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "8.99 \$",
                        maxLines: 2,
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "8.99 \$ / month",
                        maxLines: 2,
                        style: AppTextStyle.style(
                          color: Color(0xffa1a1a1),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ))
            ),
            SizedBox(width: 16.w,),
            Expanded(child: Obx(() => GestureDetector(
              onTap: () {
                subscriptionController.togglePlan("year");
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 127.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(width: 1.4, color: subscriptionController.selectedPlan.value == "year"? AppColors.primaryColor : Color(0xfff0f0f0)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "12 month",
                            maxLines: 2,
                            style: AppTextStyle.style(
                              color: Color(0xff454F5B),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "49.99 \$",
                            maxLines: 2,
                            style: AppTextStyle.style(
                              color: AppColors.textColor,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "4.16 \$ / month",
                            maxLines: 2,
                            style: AppTextStyle.style(
                              color: Color(0xffa1a1a1),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(top: -12,right: 0, left: 0, child: Center(
                    child: Container(
                      height: 23.h,
                      width: 72.w,
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(23)
                      ),
                      child: Center(
                        child: Text(
                          "Save 50%",
                          style: AppTextStyle.style(
                            color: AppColors.whiteColor,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),)
                ],
              ),
            ))
            )
          ],
        ),
        SizedBox(height: 16.h,),
        Obx(() => GestureDetector(
          onTap: () {
            subscriptionController.togglePlan("free");
          },
          child: Container(
            height: 52.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(width: 1.4, color: subscriptionController.selectedPlan.value == "free"? AppColors.primaryColor : Color(0xfff0f0f0)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                "Try the first 7 days free",
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        )),
      ],
    );
  }
}
