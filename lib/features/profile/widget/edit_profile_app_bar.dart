
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';


class EditProfileAppBar extends StatelessWidget {
  final dynamic title;
  const EditProfileAppBar({
    super.key, this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset(
                AppImages.plainArrow,
                height: 20.h,
                width: 20.w,
              )),
          SizedBox(
            width: 12.w,
          ),
          Text(
            title?? "Edit Profile",
            style: AppTextStyle.style(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}