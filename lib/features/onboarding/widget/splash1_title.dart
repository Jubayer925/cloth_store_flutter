import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

class Splash1Title extends StatelessWidget {
  const Splash1Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Build Your ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
            Text(
              "Smart",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Digital ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
            Text(
              "Fashion ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
            Text(
              "Closet",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
          ],
        )
      ],
    );
  }
}
