import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';

import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/marketplace_controller.dart';



class CheckoutProductCard extends StatelessWidget {
  final dynamic image;
  final String name;
  final String size;
  final String tag;
  final String price;
  const CheckoutProductCard({
    super.key,
    required this.controller, this.image, required this.name, required this.size, required this.tag, required this.price,
  });

  final MarketplaceController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
              color: AppColors.borderColor, width: 1.h)
      ),
      child: Padding(padding: EdgeInsets.all(16), child: Row(
        children: [
          Container(
            height: 100.h,
            width: 100.w,
            decoration: BoxDecoration(
              color: Color(0xfff0f0f0),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Image.asset(image, height: double.infinity, width: double.infinity, fit: BoxFit.contain,),
          ),
          SizedBox(width: 16.w,),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor),
              ),
              Text(
                "Size: $size . $tag",
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff637381)),
              ),
              SizedBox(height: 9.h,),
              Row(
                children: [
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
                  Spacer(),
                  Text(
                    price,
                    style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryColor),
                  ),
                ],
              )
            ],
          ))
        ],
      ),),
    );
  }
}
