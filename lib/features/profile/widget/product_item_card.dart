import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

class ProductItemCard extends StatelessWidget {
  final dynamic image;
  final String title;
  final String description;
  final String quantity;
  final String price;


  const ProductItemCard({
    super.key,required this.image, required this.title, required this.description, required this.quantity, required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(width: 1, color: const Color(0xffF0F0F0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              "Payment Summary",
              style: AppTextStyle.style(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),

            SizedBox(height: 12.h),
            Container(
              height: 0.8.h,
              width: double.infinity,
              color: const Color(0xfff0f0f0),
            ),
            SizedBox(height: 12.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 80.w, width: 80.h, color: Color(0xffF8F8F8), child: Image.asset(image, fit: BoxFit.contain,),),
                SizedBox(width: 12.w,),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: 4.h,),
                    Text(
                      description,
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff919EAB),
                      ),
                    ),
                    SizedBox(height: 8.h,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Qty:$quantity",
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryColor),
                        ),
                        Text(
                          price,
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryColor),
                        ),
                      ],
                    )
                  ],
                ))
              ],
            )


          ],
        ),
      ),
    );
  }
}
