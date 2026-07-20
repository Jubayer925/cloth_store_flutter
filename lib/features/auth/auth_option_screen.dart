import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/log_in_screen.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../common/button/common_rectangle_button.dart';
import '../../util/text_style/app_text_style.dart';

class AuthOptionScreen extends StatelessWidget {
  static const String routeName = '/auth_option_screen';
  const AuthOptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 100.h,),
            Image.asset(AppImages.splashLogo, height: 80.h, width: 80.w,),
            SizedBox(height: 16.h,),
            Text(
              "Let's You In",
              style: AppTextStyle.style(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color:  AppColors.primaryColor,
              ),
            ),
            SizedBox(height: 32.h,),
            AuthOptionContainer(
              title: "Continue with Google",
              withIcon: true,
              icon: AppImages.google,
              onTap: () {},
            ),
            SizedBox(height: 20.h,),
            AuthOptionContainer(
              title: "Continue with Apple",
              withIcon: true,
              icon: AppImages.apple,
              onTap: () {},
            ),
            SizedBox(height: 20.h,),
            AuthOptionContainer(
              title: "Continue as Guest",
              withIcon: false,
              onTap: () {},
            ),
            SizedBox(height: 32.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 1.h,width: 60.w,color: Color(0xff868686),),
                SizedBox(width: 10.h,),
                Text(
                  "Or",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff27322F),
                  ),
                ),
                SizedBox(width: 10.h,),
                Container(height: 1.h,width: 60.w,color: Color(0xff868686),)
              ],
            ),
            SizedBox(height: 32.h,),
            CommonRectangleButton(title: "Sign Up with Email", onTap: () {
              Get.toNamed(SignUpScreen.routeName);
            },),
            SizedBox(height: 38.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.c2E3227,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(SignInScreen.routeName);
                  },
                  child: Text(
                    "Sign In",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            )

          ],
        ),
      )),
    );
  }
}



class AuthOptionContainer extends StatelessWidget {
  final dynamic icon;
  final String title;
  final bool withIcon;
  final VoidCallback onTap;
  const AuthOptionContainer({
    super.key,
    this.icon,
    required this.withIcon,
    required this.title,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(width: 1, color: Color(0xffD2D2D2)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             withIcon == false? SizedBox() : SvgPicture.asset(icon, height: 24.h, width: 24.w,),
            SizedBox(width: 10.h,),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff27322F),
              ),
            )
          ],
        ),
      ),
    );
  }
}
