import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/outfit/controller/outfit_controller.dart';
import 'package:juanortega_flutter/features/outfit/widget/outfit_app_bar.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../build_closet/clothing_default_data/categoty_custom_data.dart';

class OutfitScreen extends StatelessWidget {
  static const String routeName = '/ClosetScreen';

  OutfitScreen({super.key});

  final OutfitController controller = Get.put(OutfitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(
            height: 16.h,
          ),
          OutfitAppBar(),
          SizedBox(
            height: 16.h,
          ),
          Container(width: double.infinity, height: 1.h, color: Color(0xffF2F2F2),),
          SizedBox(
            height: 20.h,
          ),
          SizedBox(
            height: 30.h,
            width: double.infinity,
            child: ListView.builder(
              padding: EdgeInsets.only(left: 20),
              scrollDirection: Axis.horizontal,
              itemCount: occasionData.length,
              itemBuilder: (context, index) {
                String categoryName = occasionData.keys.elementAt(index);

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
                              border: Border.all(width: 1, color: isSelected? AppColors.textColor : Color(0xffE5E5E5)),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              child: Row(
                                children: [
                                  isSelected? SvgPicture.asset(AppImages.blackCheck, height: 12.h, width: 12.w,) : SizedBox(),
                                  isSelected? SizedBox(width: 6.w,) : SizedBox(),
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
          SizedBox(
            height: 16.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(width: double.infinity, height: 1.h, color: Color(0xffF2F2F2),),
          ),
          SizedBox(
            height: 16.h,
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.7,
                ),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                      //height: 264.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.transparent,
                        border: Border.all(width: 1, color: const Color(0xfff1f1f1)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Expanded(child: Image.asset(AppImages.demoOutfit, fit: BoxFit.contain,)),
                            SizedBox(height: 4.h,),
                            Text(
                              "Formal Outfit",
                              style: AppTextStyle.style(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff9E9E9E)),
                            ),
                          ],
                        ),
                      )
                  );
                },
              ),
            ),
          )
        ],
      )),
    );
  }
}

