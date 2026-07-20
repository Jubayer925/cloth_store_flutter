import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/marketplace/controller/marketplace_controller.dart';
import 'package:juanortega_flutter/features/marketplace/view/screen/product_details_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../build_closet/clothing_default_data/categoty_custom_data.dart';
import '../widget/marketplace_card.dart';

class MarketplaceScreen extends StatelessWidget {
  static const routeName = '/marketplace';
   MarketplaceScreen({super.key});

  final MarketplaceController controller = Get.put(MarketplaceController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  "Marketplace",
                  style: AppTextStyle.style(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor),
                ),
                Spacer(),
                SvgPicture.asset(AppImages.searchIcon, height: 32.h, width: 32.w,),
                SizedBox(width: 12.w,),
                SvgPicture.asset(AppImages.filterIcon, height: 32.h, width: 32.w,),

              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2),),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              children: [
                SizedBox(height: 16.h,),
                MarketplaceCard(),
                SizedBox(height: 24.h,),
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
                Container(width: double.infinity, height: 1.h, color: Color(0xffF2F2F2),),
                SizedBox(
                  height: 16.h,
                ),

                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.70
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.toNamed(ProductDetailsScreen.routeName);
                      },
                      child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.transparent,
                            border: Border.all(width: 1, color: const Color(0xfff1f1f1)),
                          ),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    height: 140.h,
                                    width: double.infinity,
                                    color: Color(0xfff8f8f8),
                                    child: Image.asset(AppImages.demoShirt, fit: BoxFit.contain,),
                                  ),
                                  Positioned(top: 10, right: 10, child: SvgPicture.asset(AppImages.love, height: 24.h, width: 24.w,),),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Everlane",
                                      style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff595c53)),
                                    ),
                                    SizedBox(height: 4.h,),
                                    Text(
                                      "Summer Fashion",
                                      style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff2E3227)),
                                    ),
                                    SizedBox(height: 12.h,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          "\$78.99",
                                          style: AppTextStyle.style(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.primaryColor),
                                        ),
                                        Spacer(),
                                        SvgPicture.asset(AppImages.star, height: 14.h, width: 14.w,),
                                        SizedBox(width: 4.w,),
                                        Text(
                                          "4.5 ",
                                          style: AppTextStyle.style(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.textColor),
                                        ),
                                        Text(
                                          "(72)",
                                          style: AppTextStyle.style(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xff919EAB)),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )
                            ],
                          )
                      ),
                    );
                  },
                )

              ],
            ),),
          ))
        ],
      )),
    );
  }
}

