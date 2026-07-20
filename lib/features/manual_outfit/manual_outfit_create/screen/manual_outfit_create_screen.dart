import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/manual_outfit_controller.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/screen/new_outfit_screen.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../build_closet/clothing_default_data/categoty_custom_data.dart';

class ManualOutfitCreateScreen extends StatelessWidget {
  static const String routeName = '/ManualOutfitCreateScreen';

  ManualOutfitCreateScreen({super.key});

  final ManualOutfitController controller = Get.put(ManualOutfitController());

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> outfits = [
      {
        "name": "Hat",
        "image": AppImages.hat,
        "type": 'Headwear'
      },
      {
        "name": "Check Shirt",
        "image": AppImages.croppedShirt,
        "type": 'Tops'
      },
      {
        "name": "Check Pant",
        "image": AppImages.demoPant,
        "type": 'Bottoms'
      },
      {
        "name": "T-Shirt",
        "image": AppImages.demoShirt,
        "type": 'Tops'
      },
      {
        "name": "Jeans",
        "image": AppImages.demoPant,
        "type": 'Bottoms'
      },
      {
        "name": "Blouse",
        "image": AppImages.croppedShirt,
        "type": 'Tops'
      },
      {
        "name": "Shorts",
        "image": AppImages.demoPant,
        "type": 'Bottoms'
      },
      {
        "name": "Office Shoe",
        "image": AppImages.shoe,
        "type": 'Shoes'
      },
      {
        "name": "Sneakers",
        "image": AppImages.shoe,
        "type": 'Shoes'
      },
      {
        "name": "Cap",
        "image": AppImages.hat,
        "type": 'Headwear'
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 60.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(
                        AppImages.blackBack,
                        height: 32.h,
                        width: 32.w,
                      ),
                    ),
                    Text(
                      "Create a Outfit",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: 32.h, width: 32.w),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Container(
                height: 1.h,
                width: double.infinity,
                color: Color(0xffF2F2F2),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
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
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 30.h,
                width: double.infinity,
                child: ListView.builder(
                  padding: EdgeInsets.only(left: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryData.length,
                  itemBuilder: (context, index) {
                    String categoryName = categoryData.keys.elementAt(index);

                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(
                        height: 30.h,
                        child: Obx(() {
                          bool isSelected =
                              controller.selectedCategory.value == categoryName;

                          return GestureDetector(
                            onTap: () => controller.toggleCategory(categoryName),
                            child: IntrinsicWidth(
                              child: Container(
                                height: 32.h,
                                decoration: BoxDecoration(
                                  color: Color(0xfff7f7f7),
                                  border: Border.all(
                                      width: 1,
                                      color: isSelected
                                          ? AppColors.textColor
                                          : Color(0xffE5E5E5)),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                                  child: Row(
                                    children: [
                                      isSelected
                                          ? SvgPicture.asset(AppImages.blackCheck,
                                          height: 12.h, width: 12.w)
                                          : SizedBox(),
                                      isSelected ? SizedBox(width: 6.w) : SizedBox(),
                                      Text(
                                        categoryName,
                                        textAlign: TextAlign.center,
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 1.h,
                  width: double.infinity,
                  color: Color(0xffF2F2F2),
                ),
              ),
              SizedBox(height: 16.h),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemCount: outfits.length,
                    itemBuilder: (context, index) {
                      final outfit = outfits[index];

                      return Obx(() {
                        bool isSelected =
                        controller.isItemSelected(outfit, index);

                        return GestureDetector(
                          onTap: () => controller.toggleItemSelection(outfit, index),
                          child: Stack(
                            children: [
                              Container(
                                height: 160.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.transparent,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Image.asset(
                                          outfit['image'],
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        outfit['name'],
                                        style: AppTextStyle.style(
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff9E9E9E)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: Container(
                                  height: 20.h,
                                  width: 20.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12.r),
                                    color: isSelected
                                        ? Colors.black
                                        : Colors.transparent,
                                    border: Border.all(
                                      width: isSelected ? 0 : 1.h,
                                      color: const Color(0xffeeeeee),
                                    ),
                                  ),
                                  child: isSelected
                                      ? Icon(Icons.check,
                                      color: Colors.white, size: 16.h)
                                      : null,
                                ),
                              ),
                            ],
                          ),
                        );
                      });
                    },
                  ),
                ),
              ),
              // Add bottom padding to account for the selection container
              Obx(() => SizedBox(height: controller.selectedItems.isNotEmpty ? 140.h : 0)),
            ],
          ),
          // Bottom Selection Container
          Obx(() => controller.selectedItems.isNotEmpty
              ? Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildSelectionContainer(),
          )
              : SizedBox()),
        ],
      ),
    );
  }

  Widget _buildSelectionContainer() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: Color(0xff060606).withValues(alpha: 0.06),
            blurRadius: 16,
            offset: Offset(0, -14),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.builder(
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8.w,
                mainAxisSpacing: 8.h,
                childAspectRatio: 1,
              ),
              itemCount: controller.selectedItems.length,
              itemBuilder: (context, index) {
                final selectedItemsList = controller.getSelectedItemsList();
                final item = selectedItemsList[index];

                return Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Color(0xffF7F7F7),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(8.w),
                              child: Image.asset(
                                item['image'],
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 4.h),
                            child: Text(
                              item['name'],
                              style: AppTextStyle.style(
                                fontSize: 8.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff9E9E9E),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Remove button
                    Positioned(
                      top: 0.w,
                      right: 0.w,
                      child: GestureDetector(
                        onTap: () {
                          controller.removeSelectedItem(item['type']);
                        },
                        child: Container(
                          height: 16.w,
                          width: 16.w,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 12.w,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 21.h,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Selected Items (${controller.totalSelectedItems})",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(NewOutfitScreen.routeName);
                    if (kDebugMode) {
                      print("Selected Items: ${controller.selectedItems}");
                    }
                    // You can navigate to next screen here
                  },
                  child: Container(
                    height: 36.h,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: Text(
                        "Next",
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }
}