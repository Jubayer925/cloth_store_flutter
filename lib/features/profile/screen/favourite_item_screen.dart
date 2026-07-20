import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';

class FavouriteItemScreen extends StatelessWidget {
  static const routeName = '/favourite_item';
  const FavouriteItemScreen({super.key});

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
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(AppImages.blackBack, height: 32.h, width: 32.w,)
                ),
                SizedBox(width: 12.w,),
                Text(
                  "Favorite Items",
                  style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2),),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h,),
                Text(
                  "Your Favorite Items",
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                SizedBox(height: 4.h,),
                Text(
                  "All the items you’ve saved in marketplace appear here. Review anytime and purchase whenever you’re ready.",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff919EAB)),
                ),
                SizedBox(height: 20.h,),
                Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2),),
                SizedBox(height: 20.h,),

                ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 2,
                  itemBuilder: (context, index) {

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Container(
                        height: 104.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(width: 1, color: Color(0xffF0F0F0))
                        ),
                        child: Padding(padding: EdgeInsets.all(12), child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(height: double.infinity, width: 80.h, color: Color(0xffF8F8F8), child: Image.asset(AppImages.demoShirt, fit: BoxFit.contain,),),
                            SizedBox(width: 16.w,),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "High-Rise Denim...",
                                  maxLines: 1, overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textColor),
                                ),
                                SizedBox(height: 2.h,),
                                Text(
                                  "Denim Studio",
                                  maxLines: 1, overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff595C53)),
                                ),
                                SizedBox(height: 4.h,),
                                Text(
                                  "\$40.00",
                                  maxLines: 1, overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryColor),
                                ),
                              ],
                            )),

                            SizedBox(width: 20.w,),
                            SvgPicture.asset(AppImages.loveFill, height: 32.h, width: 32.w,),
                          ],
                        ),),
                      ),
                    );
                  },
                ),
              ],
            ),),
          ))
        ],
      )),
    );
  }
}
