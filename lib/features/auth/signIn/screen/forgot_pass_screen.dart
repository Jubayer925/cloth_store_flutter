import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/otp_verification_screen.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';

class ForgotPassScreen extends StatelessWidget {
  static const String routeName = '/forgot_pass_screen';
  ForgotPassScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h,),
              GestureDetector(
                onTap: () => Get.back(),
                child: SvgPicture.asset(
                  AppImages.blackBack,
                  height: 32.h,
                  width: 32.w,
                ),
              ),
              SizedBox(height: 24.h,),
              Text(
                "Forgot Password",
                style: AppTextStyle.style(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "Enter your email to reset your password and get back to making change",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff595C53),
                ),
              ),
              SizedBox(height: 24.h),
              FieldTitle(title: "Email address",),
              SizedBox(height: 8.h,),
              CustomTextField(
                hintText: "Enter your email address",
                controller: emailController,
                height: 52.h,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter an email";
                  } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                      .hasMatch(value)) {
                    return "Please enter a valid email";
                  }
                  return null;
                },
              ),

              SizedBox(height: 32.h,),
              CommonRectangleButton(title: "Confirm", onTap: () {
                if(_formKey.currentState!.validate()) {
                  Get.toNamed(OtpVerificationScreen.routeName);
                }
              })
            ],
          ),
        ),
      )),
    );
  }
}
