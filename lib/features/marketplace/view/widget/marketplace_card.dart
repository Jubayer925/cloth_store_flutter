import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../../util/text_style/app_text_style.dart';

class MarketplaceCard extends StatelessWidget {
  const MarketplaceCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(AppImages.cardBg, height: 120.h, width: double.infinity,),
        Positioned(
          left: 16,
          bottom: 10,
          top: 10,
          child: SizedBox(width: 176.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Discover curated fashion pieces fo our unique outfit style.",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.whiteColor),
                ),

                Text(
                  "Crafted with everyday elegance.",
                  style: AppTextStyle.style(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.whiteColor),
                ),

                SvgPicture.asset(AppImages.cardLogo, height: 20.h, width: 74.w,)
              ],
            ),
          ),
        ),
        Positioned(
            bottom: 0,
            left: 100,
            child: Image.asset(AppImages.cardGirl, height: 151.h, width: 288.w,)
        )
      ],
    );
  }
}
