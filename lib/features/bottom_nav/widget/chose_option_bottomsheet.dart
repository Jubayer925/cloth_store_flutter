import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juanortega_flutter/features/bottom_nav/widget/build_outfit_sheet.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

void showCustomBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Choose an option",
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                      child: SvgPicture.asset(AppImages.crossSvg, height: 24.h, width: 24.w,)
                  )
                ],
              ),
              SizedBox(height: 20.h,),
              SheetSameWidget(
                title: "Add to Closet",
                subtitle: "Add to your closet",
                icon: AppImages.sheetClosetIcon,
                onTap: () {},

              ),
              SizedBox(height: 20.h,),
              SheetSameWidget(
                title: "Build Outfit",
                subtitle: "Create amazing outfit combinations",
                icon: AppImages.sheetClosetOutfit,
                onTap: () {
                  Navigator.of(context).pop();
                  buildOutfitBottomSheet(context);
                },

              ),
              SizedBox(height: 20.h,),
              Container(height: 1.h, width: double.infinity, color: Color(0xffeeeeee),),
              SizedBox(height: 20.h,),
            ],
          ),
        ),
      );
    },
  );
}

class SheetSameWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final dynamic icon;
  final VoidCallback onTap;
  const SheetSameWidget({
    super.key, required this.title, required this.subtitle,required this.icon, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(width: 1, color: Color(0xffEFEFEF)),
          borderRadius: BorderRadius.circular(8)
        ),
        child: Padding(padding: EdgeInsets.all(14), child: Row(
          children: [
            SvgPicture.asset(icon, height: 44.h, width: 44.w,),
            SizedBox(width: 10.w,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 2.h,),
                Text(
                  subtitle,
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffa6a6a6),
                  ),
                ),
              ],
            ))
          ],
        ),),
      ),
    );
  }
}