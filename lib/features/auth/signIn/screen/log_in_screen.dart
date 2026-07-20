import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:juanortega_flutter/features/auth/signIn/controller/login_controller.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/forgot_pass_screen.dart';
import 'package:juanortega_flutter/features/build_closet/screen/add_cloth_option_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../auth_option_screen.dart';
import '../../signUp/screen/sign_up_screen.dart';

class SignInScreen extends StatelessWidget {
  static const String routeName = '/sign_in_screen';
  SignInScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final LogInController controller = Get.put(LogInController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Container(
        color: AppColors.primaryColor,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 60.h,),
              Padding(padding: EdgeInsets.symmetric(horizontal: 20) , child:  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppImages.whiteBack, height: 32.h, width: 32.w,)),
                  Text(
                    "Sign in to continue",
                    style: AppTextStyle.style(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.whiteColor,
                    ),
                  ),
                  SizedBox(height: 32.h, width: 32.w,)
                ],
              ),),
              SizedBox(height: 2.h,),
              Padding(padding: EdgeInsets.symmetric(horizontal: 20) , child:  Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign up to get started",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ],
              ),),
              SizedBox(height: 24.h,),
              Expanded(child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r),topRight: Radius.circular(30.r),)
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24.h,),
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
                        SizedBox(height: 16.h,),
                        FieldTitle(title: "Password",),
                        SizedBox(height: 8.h,),
                        CustomTextField(
                          hintText: "Enter your password",
                          controller: passwordController,
                          height: 52.h,
                          obscureText: controller.isPasswordHidden.value,
                          toggleVisibility: controller.togglePasswordVisibility,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Password is required";
                            } else if (value.trim().length < 6) {
                              return "Password must contain at least 6 character";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h,),

                        SizedBox(height: 20.h,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Obx(() => GestureDetector(
                                  onTap: () {
                                    controller.toggleCheckbox();
                                  },
                                  child: Container(
                                    width: 16.w,
                                    height: 16.h,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColors.c979797,
                                        width: 1.w,
                                      ),
                                      borderRadius: BorderRadius.circular(4.r),
                                      color: controller.isChecked.value
                                          ? AppColors.primaryColor
                                          : AppColors.whiteColor,
                                    ),
                                    child: controller.isChecked.value
                                        ? Icon(
                                      Icons.check,
                                      size: 12.w,
                                      color: Colors.white,
                                    )
                                        : null,
                                  ),
                                )),
                                SizedBox(width: 8.w,),
                                Text(
                                  "Remember me",
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.c2E3227,
                                  ),
                                ),

                              ],
                            ),

                            GestureDetector(
                              onTap: () {
                                Get.toNamed(ForgotPassScreen.routeName);
                              },
                              child: Text(
                                "Forget password",
                                style: AppTextStyle.style(
                                  decoration: TextDecoration.underline,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xffFF4842),
                                ),
                              ),
                            ),

                          ],
                        ),
                        SizedBox(height: 32.h,),
                        CommonRectangleButton(title: "Sign In", onTap: () {
                          if(_formKey.currentState!.validate()) {

                          }
                          Get.toNamed(AddClothOptionScreen.routeName);
                        }),
                        SizedBox(height: 32.h,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(height: 1.h,width: 60.w,color: Color(0xff868686),),
                            SizedBox(width: 10.h,),
                            Text(
                              "Or continue with",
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
                        AuthOptionContainer(
                          title: "Continue with Google",
                          withIcon: true,
                          icon: AppImages.google,
                          onTap: () {},
                        ),
                        SizedBox(height: 16.h,),
                        AuthOptionContainer(
                          title: "Continue with Apple",
                          withIcon: true,
                          icon: AppImages.apple,
                          onTap: () {},
                        ),
                        SizedBox(height: 32.h,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have an account? ",
                              style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.c2E3227,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(SignUpScreen.routeName);
                              },
                              child: Text(
                                "Sign up",
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 32.h,),
                      ],
                    ),
                  ),
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}

