import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';

class RemovingAlertContainer extends StatelessWidget {
  final dynamic image;
  final VoidCallback onCross;
  const RemovingAlertContainer({super.key, this.image, required this.onCross});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: Color(0xff3D4740)
      ),
      child: Padding(padding: EdgeInsets.all(16), child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.file(
              File(image),
              width: 48.w,
              height: 48.h,
              fit: BoxFit.cover,
            ),
          ),
          //Image.asset(image, height: 48.h, width: 48.w,),
          SizedBox(width: 12.w,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Removing Background",
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.whiteColor,
                ),
              ),
              SizedBox(height: 4.h,),
              Text(
                "Don’t close this app",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffDBDBDB),
                ),
              ),

            ],
          ),
          Expanded(child: SizedBox()),
          GestureDetector(
              onTap: onCross,
              child: SvgPicture.asset(AppImages.crossSvg, height: 22.h, width: 22.w,)
          )
        ],
      ),),
    );
  }
}
