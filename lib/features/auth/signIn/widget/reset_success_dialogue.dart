import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';

class ReSetSuccessDialogue extends StatelessWidget {
  final VoidCallback onLogin;

  const ReSetSuccessDialogue({
    super.key,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 0,
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppImages.resetSuccessLogo, height: 120.h, width: 120.w),
            const SizedBox(height: 16),
            Text(
              "Password Updated!",
              style: AppTextStyle.style(fontSize: 24,fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Text(
              "Your password has been changed. You’re all set to log in now.",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(fontSize: 14.sp, fontWeight: FontWeight.w400, color: Color(0xff595C53)),
            ),
            const SizedBox(height: 24),
            CommonRectangleButton(
              onTap: onLogin,
              title: "Login Now",
            ),
            const SizedBox(height: 16),

          ],
        ),
      ),
    );
  }
}