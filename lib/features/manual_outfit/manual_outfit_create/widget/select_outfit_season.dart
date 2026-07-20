import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/new_outfit_controler.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';

import '../../../../common/widgets/toggle_selection_icon.dart';

class SelectOutfitSeasonDialogue extends StatelessWidget {

  SelectOutfitSeasonDialogue({
    super.key,
  });

  final NewOutfitController controller = Get.find<NewOutfitController>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Select Seasons",
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                GestureDetector(
                    onTap: () {
                      controller.selectedSeason.value = "";
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close,
                        size: 24.sp, color: AppColors.textColor))
              ],
            ),
            SizedBox(
              height: 24.h,
            ),
            SeasonsRow(controller: controller, title: "Any Season",),
            SizedBox(height: 24.h,),
            SeasonsRow(controller: controller, title: "Summer",),
            SizedBox(height: 24.h,),
            SeasonsRow(controller: controller, title: "Rainy",),
            SizedBox(height: 24.h,),
            SeasonsRow(controller: controller, title: "Autumn",),
            SizedBox(height: 24.h,),
            SeasonsRow(controller: controller, title: "Late Autumn",),
            SizedBox(height: 24.h,),
            SeasonsRow(controller: controller, title: "Winter",),
            SizedBox(height: 24.h,),
            SeasonsRow(controller: controller, title: "Spring",),
            SizedBox(height: 24.h,),
            Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xffEFEFEF),
            ),


            SizedBox(
              height: 24.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.selectedSeason.value = "";
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 52.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(width: 1.w, color: Color(0xffE5E5E5))
                      ),
                      child: Padding(padding: EdgeInsets.all(16), child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Cancel",
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor,
                            ),
                          ),
                        ],
                      ),),
                    ),
                  ),
                ),
                SizedBox(width: 16.w,),
                Expanded(child: CommonRectangleButton(title: "Apply", onTap: () {
                  Navigator.pop(context);
                }))

              ],
            )

          ],
        ),
      ),
    );
  }
}

class SeasonsRow extends StatelessWidget {
  final String title;
  const SeasonsRow({
    super.key,
    required this.controller, required this.title,
  });

  final NewOutfitController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
      onTap: () {controller.selectedSeason.value = title;},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textColor),
          ),
          ToggleSelectionIcon(
            isSelected: controller.selectedSeason.value == title? true : false ,
            size: 20,
          )
        ],
      ),
    ));
  }
}
