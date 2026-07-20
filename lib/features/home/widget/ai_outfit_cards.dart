import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';


class AiOutfitCards extends StatelessWidget {
  final VoidCallback onBuilderTap;
  final VoidCallback onRateTap;
  const AiOutfitCards({
    super.key, required this.onBuilderTap, required this.onRateTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
              child: GestureDetector(
                onTap: onBuilderTap,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Image.asset(
                        AppImages.aiOutfit,
                        height: 140.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Stack(
                          children: [
                            Container(
                              height: 54.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0x700C0B09),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 6, left: 12, right: 12),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "AI Outfit Builder",
                                    style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.whiteColor),
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  Text(
                                    "Create stylish looks with AI",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.whiteColor),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )),
          SizedBox(
            width: 15.w,
          ),
          Expanded(
              child: GestureDetector(
                onTap: onRateTap,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Image.asset(
                        AppImages.rateOutfit,
                        height: 140.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Stack(
                          children: [
                            Container(
                              height: 54.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0x700C0B09),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 6, left: 12, right: 12),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Rate my Outfit",
                                    style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.whiteColor),
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  Text(
                                    "Smart ratings for your style",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.whiteColor),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
