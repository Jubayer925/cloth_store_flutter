import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/auth/signIn/controller/new_pass_controller.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/log_in_screen.dart';
import 'package:juanortega_flutter/features/auth/signIn/widget/reset_success_dialogue.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';

class NewPasswordScreen extends StatelessWidget {
  static const String routeName = '/new_password_screen';
  NewPasswordScreen({super.key});

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  final NewPassController controller = Get.put(NewPassController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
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
              "New Password",
              style: AppTextStyle.style(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              "Create a new password to continue your journey with My Closet AI",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff595C53),
              ),
            ),
            SizedBox(height: 24.h),
            FieldTitle(title: "Password",),
            SizedBox(height: 8.h,),
            Obx(() => CustomTextField(
              hintText: "Enter new password",
              controller: passwordController,
              height: 52.h,
              isPassword: true,
              obscureText: controller.isPasswordHidden.value,
              toggleVisibility: controller.togglePasswordVisibility,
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
              toggleVisibility: controller.toggleConfirmPasswordVisibility,
            ),),
            SizedBox(height: 32.h,),
            CommonRectangleButton(title: "Confirm", onTap: () {
              showDialog(
                context: context,
                builder: (context) => ReSetSuccessDialogue(
                  onLogin: () {
                    Get.toNamed(SignInScreen.routeName);
                  },
                ),
              );
            })
          ],
        ),
      )),
    );
  }
}
