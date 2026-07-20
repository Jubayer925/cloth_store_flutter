import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';



class ClosetAppBar extends StatelessWidget {
  const ClosetAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Closet",
            style: AppTextStyle.style(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textColor,
            ),
          ),
          Row(
            children: [
              SvgPicture.asset(AppImages.roundPlus, height: 32.h, width: 32.w,),
              SizedBox(width: 10.w,),
              SvgPicture.asset(AppImages.roundSearch, height: 32.h, width: 32.w,),
            ],
          )
        ],
      ),
    );
  }
}
