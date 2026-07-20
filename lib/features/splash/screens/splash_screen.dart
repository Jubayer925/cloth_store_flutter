import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/splash/controller/splash_controller.dart';
import 'package:juanortega_flutter/features/splash/widget/painter.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';
import '../../../util/app_colors/app_colors.dart';

 class SplashScreen extends StatelessWidget {

  static const String routeName = '/splash_screen';
   const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final splashController = Get.find<SplashController>();
    splashController.startTimer();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Centers vertically
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              Expanded(child: SizedBox()),
              Image.asset(AppImages.splashLogo, height: 98.h,width: 98.w,),
              SizedBox(height: 12.h,),
              Text(
                "My Closet AI",
                style: AppTextStyle.style(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff3eb489),
                ),
              ),
              SizedBox(height: 208.h,),
              Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: 1.0),
                    duration: const Duration(seconds: 2),
                    builder: (context, value, child) {
                      return SizedBox(
                        width: 56.w,
                        height: 56.h,
                        child: Center(
                          child: CustomPaint(
                            painter: ProgressPainter(
                              progress: value,
                              color: AppColors.primaryColor,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                AppImages.hangerLogo,
                                width: 32.w,
                                height: 32.h,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 32.h,),
                  Text(
                    "Version 1.0",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff27322F),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 35.h,),
            ],
          ),
        ),
      ),
    );
  }
}
