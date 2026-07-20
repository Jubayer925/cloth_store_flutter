import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/custom_button.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = '/onboarding_screen';
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: Column(
        children: [
          // ===================== PageView Section =====================
          Expanded(
            child: Stack(
              children: [
                PageView.builder(
                  controller: controller.pageController,
                  itemCount: 3,
                  onPageChanged: controller.onPageChanged,
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [

                        Image.asset(
                          controller.images[index],
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            width: double.infinity,
                            height: 642.h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.white.withValues(alpha: 0.06),
                                  Colors.white,
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                //controller.currentPage.toString() == "0" ? Splash1Title() : controller.currentPage.toString() == "1" ? Splash2Title() : Splash3Title(),
                                controller.titles[index],
                                SizedBox(height: 8.h),
                                Text(
                                  controller.subTitles[index],
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xff595C53),
                                  ),
                                ),
                                SizedBox(height: 27.h),

                                SizedBox(height: 24.h),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                // Page Indicator Dots
                Obx(
                      () => Positioned(
                    bottom: 24.h ,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (dotIndex) {
                        final isSelected = dotIndex == controller.currentPage.value;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
                          width: 8.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryColor
                                : const Color(0xffE0E0E0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  ),
                ),

                // Skip Button
                Obx(
                      () => Positioned(
                    right: 20,
                    top: 60,
                    child: controller.isLastPage
                        ? const SizedBox.shrink()
                        : GestureDetector(
                      onTap: controller.onSkipTap,
                      child: SvgPicture.asset(
                        AppImages.skip,
                        height: 32.h,
                        width: 62.h,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),

          // ===================== Divider Line =====================
          Container(width: double.infinity, height: 1.h, color: const Color(0xffF9F9F9)),

          // ===================== Bottom Button =====================
          Container(
            color: Colors.white,
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                Obx(
                      () => CustomAuthButton(
                    height: 52.h,
                    title: controller.buttonTitle,
                    onTap: controller.onContinueTap,
                  ),
                ),
                SizedBox(height: 80.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}