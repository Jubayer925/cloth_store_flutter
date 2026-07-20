import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/new_outfit_controler.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/widget/outfit_ocassion_select_dialogue.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/widget/select_outfit_season.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../build_closet/screen/edit_image_screen.dart';
import '../controller/manual_outfit_controller.dart';

class NewOutfitFinalScreen extends StatelessWidget {
  static const String routeName = '/new_outfit_final_screen';
  NewOutfitFinalScreen({super.key});

  final NewOutfitController newOutfitController = Get.find<NewOutfitController>();
  final ManualOutfitController manualOutfitController = Get.find<ManualOutfitController>();


  final TextEditingController titleController = TextEditingController();
  final TextEditingController occasionController = TextEditingController();
  final TextEditingController seasonController = TextEditingController();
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
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          color: Color(0xfff9fafb),
                          child: Obx(() {
                            final top = manualOutfitController.selectedItems['Tops'];
                            final bottom = manualOutfitController.selectedItems['Bottoms'];
                            final shoe = manualOutfitController.selectedItems['Shoes'];
                            final headwear = manualOutfitController.selectedItems['Headwear'];

                            return Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  color: newOutfitController.selectedColor.value,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    headwear != null ? Image.asset(headwear['image'], height: 60.h, width: 60.w, fit: BoxFit.contain) : SizedBox(),
                                    top != null ? Image.asset(top['image'], height: 110.h, width: 110.w, fit: BoxFit.contain) : SizedBox(),
                                    bottom != null ? Image.asset(bottom['image'], height: 180.h, width: 180.w, fit: BoxFit.contain,) : SizedBox(),
                                    shoe != null ? Image.asset(shoe['image'], height: 60.h, width: 60.w, fit: BoxFit.contain,) : SizedBox(),
                                  ],
                                ),
                              ),
                            );
                          }),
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
                        hintText: "Outfit 4",
                        controller: titleController,
                        height: 48.h,
                      ),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Occasion", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Obx(() {

                        occasionController.text = newOutfitController.selectedOccasionsValue.isEmpty
                            ? ""
                            : newOutfitController.selectedOccasionsValue.join(", ");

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
                              builder: (context) => OutfitOcassionSelect(
                              ),
                            );
                          },
                        );
                      }),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Description", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      CustomTextField(
                        hintText: "Optional details (e.g., “My formal outfit for the office.”)",
                        controller: noteController,
                        height: 120.h,
                      ),
                      SizedBox(height: 20.h,),
                      FieldTitle(title: "Seasons", fontWeight: FontWeight.w500,),
                      SizedBox(height: 8.h,),
                      Obx(() {
                        seasonController.text = newOutfitController.selectedSeason.value;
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
                              builder: (context) => SelectOutfitSeasonDialogue(
                              ),
                            );
                          },
                        );
                      }),

                      SizedBox(height: 40.h,),
                      CommonRectangleButton(title: "Save Outfit", onTap: () {}),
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
