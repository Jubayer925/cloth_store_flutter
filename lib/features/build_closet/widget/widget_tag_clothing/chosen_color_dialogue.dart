import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/build_closet/clothing_default_data/categoty_custom_data.dart';
import 'package:juanortega_flutter/features/build_closet/controller/tag_clothing_controller.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';

import '../../../../common/widgets/toggle_selection_icon.dart';

class ChosenColorDialogue extends StatelessWidget {
  ChosenColorDialogue({super.key});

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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Chosen Colors",
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.selectedColorName.value = "Orange";
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close,
                        size: 24.sp, color: AppColors.textColor),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleWhiteExpanded();
                },
                title: "Whites & Creams",
                isExpanded: controller.isWhiteExpanded.value,
                itemCount: colorDataWhite.length,
                colorData: colorDataWhite,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleBlackExpanded();
                },
                title: "Grays & Blacks",
                isExpanded: controller.isBlackExpanded.value,
                itemCount: colorDataBlack.length,
                colorData: colorDataBlack,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleRedExpanded();
                },
                title: "Red & Pinks",
                isExpanded: controller.isRedExpanded.value,
                itemCount: colorDatRed.length,
                colorData: colorDatRed,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleOrangeExpanded();
                },
                title: "Orange & Yellows",
                isExpanded: controller.isOrangeExpanded.value,
                itemCount: colorDataOrange.length,
                colorData: colorDataOrange,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleGreenExpanded();
                },
                title: "Greens",
                isExpanded: controller.isGreenExpanded.value,
                itemCount: colorGreenData.length,
                colorData: colorGreenData,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleBlueExpanded();
                },
                title: "Blues",
                isExpanded: controller.isBlueExpanded.value,
                itemCount: colorBlueData.length,
                colorData: colorBlueData,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.togglePurpleExpanded();
                },
                title: "Purples & Lavenders",
                isExpanded: controller.isPurpleExpanded.value,
                itemCount: colorPurpleData.length,
                colorData: colorPurpleData,
              )),
              Obx(()=> ColorsList(
                controller: controller,
                onDropIconTap: () {
                  controller.toggleBrownExpanded();
                },
                title: "Browns & Neutrals",
                isExpanded: controller.isBrownExpanded.value,
                itemCount: colorBrownData.length,
                colorData: colorBrownData,
              )),


              SizedBox(height: 24.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        controller.selectedColorName.value = "Orange";
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 52.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                              width: 1.w, color: const Color(0xffE5E5E5)),
                        ),
                        child: Center(
                          child: Text(
                            "Cancel",
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: CommonRectangleButton(
                      title: "Apply",
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ColorsList extends StatelessWidget {

  final VoidCallback onDropIconTap;
  final String title;
  final bool isExpanded;
  final int itemCount;
  final dynamic colorData;

  const ColorsList({
    super.key,
    required this.controller,
    required this.onDropIconTap,
    required this.title,
    required this.isExpanded,
    required this.itemCount,
    required this.colorData,
  });

  final TagClothingController controller;

  @override
  Widget build(BuildContext context) {
    
      return SizedBox(
        child: Column(
          children: [
            GestureDetector(
              onTap: onDropIconTap,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textColor,
                    ),
                  ),
                  Icon(
                    isExpanded == true? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    size: 20,
                    color: Color(0xff121212),
                  )
                ],
              ),
            ),
            SizedBox(height: 20.h,),
              isExpanded == true? ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: itemCount,
              itemBuilder: (context, index) {

                final item = colorData[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: GestureDetector(
                    onTap: () {
                      controller.selectedColorName.value = item["Name"];
                      controller.selectedColor.value = item["Color"];
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 18.h,
                              width: 18.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9.r),
                                  color: item["Color"],
                                  border: Border.all(width: 0.5.h, color: Color(0xff747474))
                              ),
                            ),
                            SizedBox(width: 8.w,),
                            Text(
                              item["Name"],
                              style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textColor,
                              ),
                            ),
                          ],
                        ),
                        Obx(()=> ToggleSelectionIcon(
                          isSelected: controller.selectedColorName.value == item["Name"]? true : false ,
                          size: 20,
                        ))
                      ],
                    ),
                  ),
                );
              },
            ) : Container(),
          ],
        ),
      );
    }
  }

