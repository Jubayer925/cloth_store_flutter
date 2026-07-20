import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/build_closet/controller/tag_clothing_controller.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';

import '../../../../common/widgets/toggle_selection_icon.dart';

class SelectSizeDialogue extends StatelessWidget {

  SelectSizeDialogue({
    super.key,
  });

  final TagClothingController controller = Get.find<TagClothingController>();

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
                  "Select Size",
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                GestureDetector(
                    onTap: () {
                      controller.selectedSize.value = "";
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close,
                        size: 24.sp, color: AppColors.textColor))
              ],
            ),
            SizedBox(
              height: 24.h,
            ),
            SizeRow(controller: controller, title: "XS",),
            SizedBox(height: 24.h,),
            SizeRow(controller: controller, title: "S",),
            SizedBox(height: 24.h,),
            SizeRow(controller: controller, title: "M",),
            SizedBox(height: 24.h,),
            SizeRow(controller: controller, title: "L",),
            SizedBox(height: 24.h,),
            SizeRow(controller: controller, title: "XL",),
            SizedBox(height: 24.h,),
            SizeRow(controller: controller, title: "XXL",),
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
                      controller.selectedSize.value = "";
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

class SizeRow extends StatelessWidget {
  final String title;
  const SizeRow({
    super.key,
    required this.controller, required this.title,
  });

  final TagClothingController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
      onTap: () {controller.selectedSize.value = title;},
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
            isSelected: controller.selectedSize.value == title? true : false ,
            size: 20,
          )
        ],
      ),
    ));
  }
}
