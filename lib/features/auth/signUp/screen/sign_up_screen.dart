import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/log_in_screen.dart';
import 'package:juanortega_flutter/features/auth/signUp/controller/signup_controller.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/email_verification_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../../util/text_style/app_text_style.dart';
import '../../auth_option_screen.dart';

class SignUpScreen extends StatelessWidget {
  static const String routeName = '/sign_up_screen';
  SignUpScreen({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController genderController = TextEditingController();

  final SignUpaController controller = Get.put(SignUpaController());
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
                    "Create Account",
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
                        FieldTitle(title: "Full Name",),
                        SizedBox(height: 8.h,),
                        CustomTextField(
                          hintText: "Enter your full name",
                          controller: nameController,
                          height: 52.h,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Name is required";
                            } else if (value.trim().length < 3) {
                              return "Name must contain at least 3 character";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h,),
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
                        FieldTitle(title: "Date of Birth",),
                        SizedBox(height: 8.h,),
                        CustomTextField(
                          onTap: () async {
                            FocusScope.of(context).requestFocus(FocusNode());
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              dateController.text =
                              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                            }
                          },
                          hintText: "dd/mm/yyyy",
                          controller: dateController,
                          rightIcon: SvgPicture.asset(AppImages.calendar),
                          height: 52.h,
                          read: true,
                        ),
                        SizedBox(height: 16.h,),
                        FieldTitle(title: "Gender",),
                        SizedBox(height: 8.h,),
                        Obx(() => Container(
                          height: 52.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.transparent,
                            border: Border.all(width: 1, color: const Color(0xfff0f0f0)),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              value: controller.selectedGender.value,
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 16,
                                color: Color(0xff121212),
                              ),
                              items: [
                                "Male",
                                "Female",
                                "Others",
                              ].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: AppTextStyle.style(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xff121212),
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? val) {
                                if (val != null) {
                                  controller.updateGender(val);
                                }
                              },
                            ),
                          ),
                        )),
                        SizedBox(height: 20.h,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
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
                              ],
                            ),
                            SizedBox(width: 8.w,),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "I agree to the ",
                                      style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor,
                                      ),
                                    ),
                                    Text(
                                      "Terms of Use ",
                                      style: AppTextStyle.style(
                                        decoration: TextDecoration.underline,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                    Text(
                                      "and",
                                      style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "Privacy Policy",
                                  style: AppTextStyle.style(
                                    decoration: TextDecoration.underline,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ],
                            )),



                          ],
                        ),
                        SizedBox(height: 32.h,),
                        CommonRectangleButton(title: "Sign Up", onTap: () {
                          if(_formKey.currentState!.validate()) {

                          }
                          Get.toNamed(EmailVerificationScreen.routeName);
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
                        SizedBox(height: 20.h,),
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

class FieldTitle extends StatelessWidget {
  final String title;
  final FontWeight? fontWeight;
  const FieldTitle({
    super.key, required this.title, this.fontWeight
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyle.style(
        fontSize: 14.sp,
        fontWeight: fontWeight?? FontWeight.w400,
        color: AppColors.textColor,
      ),
    );
  }
}