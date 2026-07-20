import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';



class CaptureCameraScreen extends StatelessWidget {
  final VoidCallback onTap;
  const CaptureCameraScreen({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(width: 1.w, color: Color(0xffF0F0F0))
        ),
        child: Padding(padding: EdgeInsets.all(16), child: Row(
          children: [
            SvgPicture.asset(AppImages.cameraSvg, height: 48.h, width: 48.w,),
            SizedBox(width: 12.w,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Capture from Camera",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 4.h,),
                Text(
                  "Take a photo of your clothing",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff767676),
                  ),
                ),

              ],
            )
          ],
        ),),
      ),
    );
  }
}
