import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../util/text_style/app_text_style.dart';


class Features extends StatelessWidget {
  const Features({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
            SizedBox(width: 8.w,),
            Text(
              "Highlighted in contractor feed",
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h,),
        Row(
          children: [
            SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
            SizedBox(width: 8.w,),
            Text(
              "Top placement in search results",
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h,),
        Row(
          children: [
            SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
            SizedBox(width: 8.w,),
            Text(
              "Instant visibility boost for more responses",
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h,),
        Row(
          children: [
            SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
            SizedBox(width: 8.w,),
            Expanded(
              child: Text(
                "Track how many contractors viewed your post",
                maxLines: 2,
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

