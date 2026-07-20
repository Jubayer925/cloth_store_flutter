import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/features/build_closet/controller/tag_clothing_controller.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_tag_clothing/category_selection_dialogue.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_tag_clothing/chosen_color_dialogue.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_tag_clothing/occasion_selection_dialogue.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_tag_clothing/select_season_dialogue.dart';
import 'package:juanortega_flutter/features/build_closet/widget/widget_tag_clothing/select_size_dialogue.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/build_closet_controller.dart';
import 'edit_image_screen.dart';

class TagClothingScreen extends StatelessWidget {
  static const String routeName = '/tag_clothing_screen';
  TagClothingScreen({super.key});

  final BuildClosetController buildClosetController = Get.find<BuildClosetController>();
  final TagClothingController tagClothingController = Get.find<TagClothingController>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController occasionController = TextEditingController();
  final TextEditingController seasonController = TextEditingController();
  final TextEditingController sizeController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          SizedBox(
            height: 50.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    buildClosetController.resetTransformations();
                    Get.back();
                  },
                  child: SvgPicture.asset(
                    AppImages.blackBack,
                    height: 32.h,
                    width: 32.w,
                  ),
                ),
                Text(
                  "Tag Clothing Item",
                  style: AppTextStyle.style(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(
                  height: 32.h,
                  width: 32.w,
                )

              ],
            ),
          ),
          SizedBox(
            height: 14.h,
          ),
          Container(
            height: 1.h,
            width: double.infinity,
            color: Color(0xfff2f2f2),
          ),
          Expanded(child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 375.h,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Container(
                        height: 375.h,
                        width: double.infinity,
                        decoration: BoxDecoration(color: Color(0xfff9fafb)),
                        child: Center(
                          child: Obx(() => Transform.rotate(
                            angle: buildClosetController.rotationAngle * 3.1415926535 / 180,
                            child: Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.rotationY(buildClosetController.isHorizontallyFlipped.value == true ? 3.1415926535 : 0),
                              child: Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.rotationX(buildClosetController.isVerticallyFlipped.value == true ? 3.1415926535 : 0),
                                  child: Image.memory(
                                    buildClosetController.bgRemovedImageBytes.value!,
                                    height: 310.h,
                                    width: 310.w,
                                    fit: BoxFit.contain,
                                  )
                              ),
                            ),
                          )),
                        ),
                      ),
                      Positioned(bottom: 32, right: 16,child: GestureDetector(
                          onTap: () {
                            Get.toNamed(EditImageScreen.routeName);
                          },
                          child: SvgPicture.asset(AppImages.penEdit, height: 44.h, width: 44.w,)),
                      )
                    ],
                  )
                ),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEDEDED),
                        blurRadius: 28,
                        offset: const Offset(0, -3),
                        spreadRadius: 0,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20), child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FieldTitle(title: "Title/Name", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      CustomTextField(
                        hintText: "e.g., Black Hoodie",
                        controller: titleController,
                        height: 48.h,
                      ),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Category", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Obx(() {
                        categoryController.text = tagClothingController.selectedCategoryValue.value;
                        return CustomTextField(
                          fieldColor: Color(0xffF9FAFB),
                          hintText: "Select category",
                          controller: categoryController,
                          height: 48.h,
                          rightIcon:  Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: Color(0xff121212),
                          ),
                          read: true,
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => CategorySelectionDialogue(
                                onApply: () {

                                },
                              ),
                            );
                          },
                        );
                      }),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Occasion", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Obx(() {

                        occasionController.text = tagClothingController.selectedOccasionsValue.isEmpty
                            ? ""
                            : tagClothingController.selectedOccasionsValue.join(", ");

                        return CustomTextField(
                          fieldColor: Color(0xffF9FAFB),
                          hintText: "Select occasion",
                          controller: occasionController,
                          height: 48.h,
                          rightIcon:  Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: Color(0xff121212),
                          ),
                          read: true,
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => OccasionSelectionDialogue(
                              ),
                            );
                          },
                        );
                      }),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Colors", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Obx( () =>Container(
                            height: 48.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: tagClothingController.selectedColor.value,
                              borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight:  Radius.circular(12) )
                            ),
                          )),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: Color(0xffF9FAFB),
                            ),
                            child: Padding(padding: EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12
                            ), child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Chosen color",
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textColor,
                                  ),
                                ),
                                SizedBox(height: 6.h,),
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) => ChosenColorDialogue(),
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(30),
                                      border: Border.all(width: 1, color: Color(0xffe5e5e5))
                                    ),
                                    child: Padding(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                                      child: Obx( () => Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ClipOval(
                                          child: Container(
                                            height: 16.h,
                                            width: 16.w,
                                            color: tagClothingController.selectedColor.value
                                          ),
                                        ),
                                        SizedBox(width: 6.w,),
                                        Text(
                                          tagClothingController.selectedColorName.value.toString(),
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.textColor,
                                          ),
                                        ),
                                      ],
                                    )),
                                    ),
                                  ),
                                ),
                              ],
                            ),),
                          )
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Seasons", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Obx(() {
                        seasonController.text = tagClothingController.selectedSeason.value;
                        return CustomTextField(
                          fieldColor: Color(0xffF9FAFB),
                          hintText: "Select seasons",
                          controller: seasonController,
                          height: 48.h,
                          rightIcon:  Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: Color(0xff121212),
                          ),
                          read: true,
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => SelectSeasonDialogue(
                              ),
                            );
                          },
                        );
                      }),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Size", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Obx(() {
                        sizeController.text = tagClothingController.selectedSize.value;
                        return CustomTextField(
                          fieldColor: Color(0xffF9FAFB),
                          hintText: "Select size",
                          controller: sizeController,
                          height: 48.h,
                          rightIcon:  Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: Color(0xff121212),
                          ),
                          read: true,
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => SelectSizeDialogue(
                              ),
                            );
                          },
                        );
                      }),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Notes", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      CustomTextField(
                        hintText: "Optional details (e.g., “My Best shirt in the  last month”)",
                        controller: noteController,
                        height: 120.h,
                      ),
                      SizedBox(height: 40.h,),
                      CommonRectangleButton(title: "Save To Closet", onTap: () {}),
                      SizedBox(height: 16.h,),
                      GestureDetector(
                        onTap: () {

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
                      SizedBox(height: 40.h,),
                    ],
                  ),),
                )
              ],
            ),
          )),


        ],
      ),
    );
  }
}
