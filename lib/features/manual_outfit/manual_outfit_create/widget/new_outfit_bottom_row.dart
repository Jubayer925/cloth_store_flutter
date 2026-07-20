import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';

class NewOutfitBottomRow extends StatelessWidget {
  final VoidCallback onBgTap;
  final VoidCallback onNextTap;
  const NewOutfitBottomRow({super.key, required this.onBgTap, required this.onNextTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        Expanded(
          child: GestureDetector(
            onTap: onBgTap,
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                color: Color(0xfff4f6f8),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppImages.colorIcon, height: 20.h, width: 20.w,),
                    SizedBox(width: 6.w,),
                    Text(
                      "Background",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.c25221F,
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),

        SizedBox(width: 14.w,),
        Expanded(
          child: GestureDetector(
            onTap: onNextTap,
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Next",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    SizedBox(width: 6.w,),
                    SvgPicture.asset(AppImages.nextArrow, height: 20.h, width: 20.w,)
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
