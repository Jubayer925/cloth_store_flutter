import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/manual_outfit_controller.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/new_outfit_controler.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/screen/new_outfit_final_screen.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/widget/new_outfit_bottom_row.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../widget/outfit_bg_color_dialogue.dart';

class NewOutfitScreen extends StatelessWidget {
  static const routeName = '/NewOutfitScreen';

  NewOutfitScreen({super.key});

  final ManualOutfitController manualOutfitController =
      Get.find<ManualOutfitController>();
  final NewOutfitController newOutfitController =
      Get.put(NewOutfitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Column(
        children: [
          SizedBox(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  child: SvgPicture.asset(
                    AppImages.blackBack,
                    height: 32.h,
                    width: 32.w,
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
                Text(
                  "New Outfit",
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
            height: 16.h,
          ),
          Container(
            height: 1.h,
            width: double.infinity,
            color: Color(0xfff2f2f2),
          ),
          Expanded(
              child: Container(
            height: double.infinity,
            width: double.infinity,
            color: Color(0xfff9fafb),
            child: Obx(() {
              final top = manualOutfitController.selectedItems['Tops'];
              final bottom = manualOutfitController.selectedItems['Bottoms'];
              final shoe = manualOutfitController.selectedItems['Shoes'];
              final headwear = manualOutfitController.selectedItems['Headwear'];

              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Container(
                  color: newOutfitController.selectedColor.value,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      headwear != null ? Image.asset(headwear['image'], height: 100, width: 100, fit: BoxFit.contain) : SizedBox(),
                      top != null ? Image.asset(top['image'], height: 150, width: 150, fit: BoxFit.contain) : SizedBox(),
                      bottom != null ? Image.asset(bottom['image'], height: 220, width: 200, fit: BoxFit.contain,) : SizedBox(),
                      shoe != null ? Image.asset(shoe['image'], height: 100, width: 100, fit: BoxFit.contain,) : SizedBox(),
                    ],
                  ),
                ),
              );
            }),
          )
          ),
          Container(
            height: 0.4.h,
            width: double.infinity,
            color: Color(0xffededed),
          ),
          SizedBox(
            height: 100.h,
            child: Padding(
              padding: EdgeInsets.only(top: 16.h),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: NewOutfitBottomRow(
                  onBgTap: () {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => OutfitBgColorDialogue(),
                    );
                  },
                  onNextTap: () {
                    Get.toNamed(NewOutfitFinalScreen.routeName);
                  },
                ),
              ),
            ),
          )
        ],
      )),
    );
  }
}
