


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

class OutfitCardWidget extends StatelessWidget {
  const OutfitCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 300.h,
      width: 200.w,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(12))
      ),
      child: Image.asset(AppImages.outfitMendDress),
    );
  }
}
