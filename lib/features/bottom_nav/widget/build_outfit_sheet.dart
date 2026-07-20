import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/ai_outfit/presentation/screens/ai_outfit_builder_screen.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/screen/manual_outfit_create_screen.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import 'chose_option_bottomsheet.dart';

void buildOutfitBottomSheet(BuildContext context) {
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
                    "Build Outfit",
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
              Text(
                "Choose how you want to create your look",
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffa6a6a6),
                ),
              ),
              SizedBox(height: 20.h,),
              SheetSameWidget(
                title: "AI Outfit Creation",
                subtitle: "Smart outfit suggestions",
                icon: AppImages.sheetClosetAiOutfit,
                onTap: () {
                  Get.toNamed(AiOutfitBuilderScreen.routeName);
                },

              ),
              SizedBox(height: 20.h,),
              SheetSameWidget(
                title: "Manual Outfit Creation",
                subtitle: "Mix & match manually",
                icon: AppImages.sheetClosetManualOutfit,
                onTap: () {
                  Get.toNamed(ManualOutfitCreateScreen.routeName);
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