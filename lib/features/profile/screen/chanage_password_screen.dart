import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/features/profile/controller/change_password_controller.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const String routeName = '/change_password_screen';

   ChangePasswordScreen({super.key});

  final TextEditingController currentController = TextEditingController();
  final TextEditingController newController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  final ChangePassController controller = Get.put(ChangePassController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h,),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: SvgPicture.asset(
                      AppImages.blackBack,
                      height: 32.h,
                      width: 32.w,
                    ),
                  ),
                  SizedBox(width: 12.w,),
                  Text(
                    "Password Change",
                    style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
          
                ],
              ),
              SizedBox(height: 30.h,),
              Text(
                "Secure Your Account",
                style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "Protect your account by updating your password. Enter your current password and set a new one to keep your account safe.",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff919EAB),
                ),
              ),
              SizedBox(height: 24.h),
              FieldTitle(title: "Current Password",),
              SizedBox(height: 8.h,),
              Obx(() => CustomTextField(
                hintText: "Enter your current password",
                controller: currentController,
                height: 52.h,
                isPassword: true,
                obscureText: controller.isCurrentHidden.value,
                toggleVisibility: controller.toggleCurrentVisibility,
              ),),
          
              SizedBox(height: 16.h,),
              FieldTitle(title: "New Password",),
              SizedBox(height: 8.h,),
              Obx(() => CustomTextField(
                hintText: "Enter your new password",
                controller: newController,
                height: 52.h,
                isPassword: true,
                obscureText: controller.isNewHidden.value,
                toggleVisibility: controller.toggleNewVisibility,
              ),),
          
              SizedBox(height: 16.h,),
              FieldTitle(title: "Confirm Password",),
              SizedBox(height: 8.h,),
              Obx(() => CustomTextField(
                hintText: "Enter your confirm password",
                controller: confirmController,
                height: 52.h,
                isPassword: true,
                obscureText: controller.isConfirmHidden.value,
                toggleVisibility: controller.toggleConfirmVisibility,
              ),),
          
          
              SizedBox(height: 32.h,),
              CommonRectangleButton(title: "Save Change", onTap: () {
              })
            ],
          ),
        ),
      )),
    );
  }
}
