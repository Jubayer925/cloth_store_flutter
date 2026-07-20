import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/build_closet/clothing_default_data/categoty_custom_data.dart';
import 'package:juanortega_flutter/features/build_closet/controller/tag_clothing_controller.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_tag_clothing/add_custom_category_dialogue.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';

class CategorySelectionDialogue extends StatelessWidget {
  final VoidCallback onApply;

  CategorySelectionDialogue({
    super.key,
    required this.onApply,
  });

  final TagClothingController controller = Get.put(TagClothingController());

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
                  "Select Category",
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                GestureDetector(
                    onTap: () {
                      controller.selectedCategoryValue.value = "";
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close,
                        size: 24.sp, color: AppColors.textColor))
              ],
            ),
            SizedBox(
              height: 24.h,
            ),
            CustomTextField(
              hintText: "Search category...",
              controller: TextEditingController(),
              height: 48.h,
              leftIcon: Icon(
                Icons.search,
                size: 24,
                color: Color(0xff979797),
              ),
            ),
            SizedBox(
              height: 24.h,
            ),
            SizedBox(
              height: 30.h,
              width: double.infinity,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.horizontal,
                itemCount: categoryData.length,
                itemBuilder: (context, index) {
                  String categoryName = categoryData.keys.elementAt(index);

                  return Padding(
                    padding: const EdgeInsets.only(right: 24),
                    child: SizedBox(
                      height: 30.h,
                      child: Obx(() {
                        bool isSelected =
                            controller.selectedCategory.value == categoryName;

                        return GestureDetector(
                          onTap: () => controller.toggleCategory(categoryName),
                          child: IntrinsicWidth(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  categoryName,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textColor,
                                  ),
                                ),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 2.h,
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : Colors.transparent,
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: 24.h,
            ),

            Obx(() => SizedBox(
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 135,
                  mainAxisSpacing: 8.h,
                  crossAxisSpacing: 8.h,
                  mainAxisExtent: 32.h,
                ),
                itemCount: categoryData[controller.selectedCategory.value.toString()]?.length ?? 0,
                itemBuilder: (context, index) {
                  final itemName = categoryData[controller.selectedCategory.value.toString()]![index];
                  return IntrinsicWidth(
                    child: GestureDetector(
                      onTap: () {
                        controller.selectedCategoryValue.value = itemName;
                      },
                      child: Obx(() => Container(
                        height: 32.h,
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                              color: controller.selectedCategoryValue.value == itemName? AppColors.primaryColor : Color(0xFFE5E5E5),
                              width: 1
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          itemName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.style(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: controller.selectedCategoryValue.value == itemName? AppColors.primaryColor : AppColors.textColor,
                          ),
                        ),
                      )),
                    ),
                  )
                  ;
                },
              ),
            )),
            SizedBox(
              height: 24.h,
            ),
            Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xffEFEFEF),
            ),
            SizedBox(
              height: 24.h,
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => AddCustomCategoryDialogue(
                  ),
                );
              },
              child: Row(
                children: [
                  Icon(Icons.add, size: 18, color: AppColors.primaryColor,),
                  Text(
                    "Add Custom Category",
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor),
                  ),
                ],
              ),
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
                      controller.selectedCategoryValue.value = "";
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
