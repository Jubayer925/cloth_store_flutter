import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/marketplace/controller/marketplace_controller.dart';
import 'package:juanortega_flutter/features/marketplace/view/screen/checkout_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../../util/text_style/app_text_style.dart';

class ProductDetailsScreen extends StatelessWidget {
  static const routeName = '/product_details';

   ProductDetailsScreen({super.key});

  final MarketplaceController controller = Get.find<MarketplaceController>();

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
                  "Product Details",
                  style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Expanded(child: SingleChildScrollView(
            child: Column(
              children: [
                Container(height: 325.h, width: double.infinity, color: Color(0xffF8F8F8), child: Image.asset(AppImages.demoShirt, fit: BoxFit.contain,),),
                SizedBox(height: 16.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Everlane",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff595c53)),
                      ),
                      SizedBox(height: 4.h,),
                      Text(
                        "Summer Fashion",
                        style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff2E3227)),
                      ),
                      SizedBox(height: 12.h,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "\$78.99",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor),
                          ),
                          Spacer(),
                          SvgPicture.asset(AppImages.star, height: 14.h, width: 14.w,),
                          SizedBox(width: 4.w,),
                          Text(
                            "4.5 ",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textColor),
                          ),
                          Text(
                            "(72)",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff919EAB)),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Text(
                        "Select Your Size:",
                        style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor),
                      ),
                      SizedBox(height: 8.h,),
                      Row(
                        children: [
                          SizeContainer(controller: controller,sizeName: "XS",),
                          SizedBox(width: 12.w,),
                          SizeContainer(controller: controller,sizeName: "S",),
                          SizedBox(width: 12.w,),
                          SizeContainer(controller: controller,sizeName: "M",),
                          SizedBox(width: 12.w,),
                          SizeContainer(controller: controller,sizeName: "L",),
                          SizedBox(width: 12.w,),
                          SizeContainer(controller: controller,sizeName: "XL",),
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Row(
                        children: [
                          Text(
                            "Status: ",
                            style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor),
                          ),
                          Text(
                            "Available",
                            style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Text(
                        "Product Description",
                        style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor),
                      ),
                      SizedBox(height: 4.h,),
                      Text(
                        "Summer Fashion by Everlane brings a clean, modern, and effortlessly stylish look designed for warm-weather comfort. Crafted from lightweight, breathable premium cotton, it offers a soft feel and a relaxed fit that’s perfect for everyday wear. The minimal design and high-quality finishing make it versatile enough for casual outings, weekend plans, or laid-back gatherings. Available in multiple colors and sizes, this piece combines comfort, durability, and timeless style—an essential addition to your summer wardrobe.",
                        style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff637381)),
                      ),
                      SizedBox(height: 13.h,),

                    ],
                  ),
                ),
              ],
            ),
          )),
          Container( width: double.infinity,color: Colors.white, child: Column(
            children: [
              Container(height: 1.h, width: double.infinity, color: Color(0xfff0f0f0),),
              SizedBox(height: 20.h,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "1 item",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textColor),
                        ),
                        SizedBox(height: 4.h,),
                        Text(
                          "\$78.00",
                          style: AppTextStyle.style(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor),
                        ),
                      ],
                    ),
                    Spacer(),
                    GestureDetector(
                        onTap: () {
                          controller.decrementItemCount();
                        },
                        child: SvgPicture.asset(AppImages.roundMinus, height: 32.h, width: 32.w,)),
                    SizedBox(width: 14.w,),
                    Obx(() => Text(
                      controller.itemCount.value.toString(),
                      style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textColor),
                    ),),
                    SizedBox(width: 14.w,),
                    GestureDetector(
                      onTap: () {
                        controller.incrementItemCount();
                      },
                        child: SvgPicture.asset(AppImages.roundPls, height: 32.h, width: 32.w,)),

                  ],
                ),
              ),
              SizedBox(height: 16.h,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CommonRectangleButton(title: "Buy Now", onTap: () {
                  Get.toNamed(CheckoutScreen.routeName);
                }),
              )
            ],
          ),)
        ],
      )),
    );
  }
}

class SizeContainer extends StatelessWidget {
  final String sizeName;
  const SizeContainer({
    super.key,
    required this.controller, required this.sizeName,
  });

  final MarketplaceController controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        controller.selectedSize.value = sizeName;
      },
      child: Obx( () => Container(
        height: 40.h,
        width: 40.w,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(width: 1.h,color: Color(0xffDFE3E8)),
            color: controller.selectedSize.value == sizeName? AppColors.primaryColor : Colors.transparent
        ),
        child: Center(
          child: Text(
            sizeName,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textColor),
          ),
        ),
      )),
    );
  }
}
