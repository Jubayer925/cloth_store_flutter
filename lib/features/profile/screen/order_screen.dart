import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/profile/controller/order_controller.dart';
import 'package:juanortega_flutter/features/profile/screen/order_details_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../widget/order_status.dart';

class OrderScreen extends StatelessWidget {
  static const routeName = '/order';
   OrderScreen({super.key});

  final OrderController controller = Get.put(OrderController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(AppImages.blackBack, height: 32.h, width: 32.w,)
                ),
                SizedBox(width: 12.w,),
                Text(
                  "Orders",
                  style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2),),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h,),
                Text(
                  "Track Your Orders history",
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                SizedBox(height: 4.h,),
                Text(
                  "View all your current and past orders, check details, and stay updated on delivery status.",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff919EAB)),
                ),
                SizedBox(height: 20.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    OrderStatus(controller: controller, text: "All",),
                    SizedBox(width: 12.w,),
                    OrderStatus(controller: controller, text: "Delivered",),
                    SizedBox(width: 12.w,),
                    OrderStatus(controller: controller, text: "Pending",),
                    SizedBox(width: 12.w,),
                  ],
                ),

                SizedBox(height: 20.h,),
                Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2),),
                SizedBox(height: 20.h,),

                ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 2,
                  itemBuilder: (context, index) {

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed(OrderDetailsScreen.routeName);
                        },
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(width: 1, color: Color(0xffF0F0F0))
                          ),
                          child: Padding(padding: EdgeInsets.all(12), child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(height: 80.h, width: 80.h, color: Color(0xffF8F8F8), child: Image.asset(AppImages.demoShirt, fit: BoxFit.contain,),),
                                  SizedBox(width: 16.w,),
                                  Expanded(child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "High-Rise Denim...",
                                        maxLines: 1, overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.style(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.textColor),
                                      ),
                                      SizedBox(height: 2.h,),
                                      Text(
                                        "Denim Studio",
                                        maxLines: 1, overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.style(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff595C53)),
                                      ),
                                      SizedBox(height: 4.h,),
                                      Text(
                                        "\$40.00",
                                        maxLines: 1, overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.style(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.primaryColor),
                                      ),
                                    ],
                                  )),

                                  SizedBox(width: 20.w,),
                                  Container(
                                    height: 26.h,
                                    width: 70.w,
                                    decoration: BoxDecoration(
                                      color: Color(0xff25c876).withValues(alpha: 0.13),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Delivered",
                                        style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff25c876)),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: 12.h,),
                              Container(height: 0.8.h, width: double.infinity, color: Color(0xfff0f0f0),),
                              SizedBox(height: 12.h,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Order Date",
                                    maxLines: 1, overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor),
                                  ),

                                  Text(
                                    "15 July 2025, 10:00 AM",
                                    maxLines: 1, overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor),
                                  ),
                                ],
                              ),

                              SizedBox(height: 12.h,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Order ID",
                                    maxLines: 1, overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor),
                                  ),

                                  Text(
                                    "#BOK 782 085",
                                    maxLines: 1, overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor),
                                  ),
                                ],
                              )
                            ],
                          ),),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),),
          ))
        ],
      )),
    );
  }
}

