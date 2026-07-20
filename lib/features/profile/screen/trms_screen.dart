import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/features/profile/screen/privacy_screen.dart';
import 'package:juanortega_flutter/features/profile/widget/edit_profile_app_bar.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';

import '../../../util/text_style/app_text_style.dart';

class TermsScreen extends StatelessWidget {
  static const routeName = '/terms_screen';
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          EditProfileAppBar(title: "Terms of Use",),
          SizedBox(height: 16.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2),),
          SizedBox(height: 20.h,),
          Expanded(child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Last Updated: November 2025",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),
                  SizedBox(height: 6.h,),
                  Text(
                    "Welcome to My Closet AI. By accessing or using our mobile application, you agree to be bound by these Terms of Use. Please read them carefully.",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),
                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Eligibility",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "You must be at least 13 years old (or the legal age in your country) to use this App. By using the App, you confirm that you meet the eligibility requirements.",),


                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Account Registration",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "You are responsible for providing accurate information when creating an account.",),
                  PrivacyDescription(title: "You must keep your login credentials secure.",),
                  PrivacyDescription(title: "You are responsible for all activity that occurs under your account.",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Use of the App",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "You may use the App only for personal, non-commercial purposes.",),
                  PrivacyDescription(title: "You agree not to misuse the App (e.g., reverse-engineering, copying, reselling, or hacking).",),
                  PrivacyDescription(title: "Content you upload (e.g., clothing photos) must be your own or you must have permission to use it.",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "AI-Powered Features",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "Our AI provides outfit recommendations and ratings. These are suggestions only and not guaranteed to be accurate, complete, or error-free. You acknowledge that results may vary.",),


                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "User Content",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "You retain ownership of your uploaded clothing photos and outfit data.",),
                  PrivacyDescription(title: "By uploading, you grant us a license to process your content for providing App services (e.g., generating outfits, storing closet items).",),
                  PrivacyDescription(title: "We do not sell your personal content to third parties.",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Termination",),
                  SizedBox(height: 8.h,),
                  Text(
                    "We reserve the right to suspend or terminate your account if you violate these Terms of Use.",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Changes to Terms",),
                  SizedBox(height: 8.h,),
                  Text(
                    "We may update these Terms of Use from time to time. Updates will be posted in the App with a revised “Last Updated” date.",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),

                  SizedBox(height: 24.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "App version 1.1.0",
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff637381),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h,),
                ],
              ),
            ),
          ))
        ],
      )),
    );
  }
}