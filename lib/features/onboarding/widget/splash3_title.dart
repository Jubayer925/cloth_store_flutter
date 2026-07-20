import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

class Splash3Title extends StatelessWidget {
  const Splash3Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Stay ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
            Text(
              "Stylish ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
            Text(
              "And",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Inspired ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
            Text(
              "Every ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
            Text(
              "Day",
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
