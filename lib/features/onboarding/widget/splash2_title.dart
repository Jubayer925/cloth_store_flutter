import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

class Splash2Title extends StatelessWidget {
  const Splash2Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Get ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
            Text(
              "Personalized ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
            Text(
              "AI",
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
              "Outfit ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color:  AppColors.primaryColor,
              ),
            ),
            Text(
              "Ideas ",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 26.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff27322F),
              ),
            ),
            Text(
              "Instantly",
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
