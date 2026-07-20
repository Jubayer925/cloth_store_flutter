import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/features/profile/widget/edit_profile_app_bar.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';

import '../../../util/text_style/app_text_style.dart';

class PrivacyScreen extends StatelessWidget {
  static const routeName = '/privacy_screen';
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          EditProfileAppBar(title: "Privacy Policy",),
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
                    "We value your privacy. This Privacy Policy explains how we collect, use, and protect your personal data when you use My Closet AI.",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),
                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Information We Collect",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "Account Information: Name, email, date of birth, style preferences.",),
                  PrivacyDescription(title: "Closet Data: Clothing photos, tags (color, style, season, etc.).",),
                  PrivacyDescription(title: "App Usage Data: Interactions, saved outfits, feedback.",),
                  PrivacyDescription(title: "Device Data: Device type, operating system, and app analytics.",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "How We Use Your Data",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "To provide core features (closet management, outfit building, fit check).",),
                  PrivacyDescription(title: "To personalize outfit recommendations using AI.",),
                  PrivacyDescription(title: "To improve the App through analytics and feedback.",),
                  PrivacyDescription(title: "To send you notifications (daily outfit ideas, weather-based suggestions, etc.).",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Data Sharing",),
                  SizedBox(height: 8.h,),
                  PrivacyDescription(title: "We do not sell or rent your data to third parties.",),
                  PrivacyDescription(title: "We may share anonymized data for analytics and improvement.",),
                  PrivacyDescription(title: "We may disclose data if required by law.",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Data Security",),
                  SizedBox(height: 8.h,),
                  Text(
                    "We use encryption, secure servers, and authentication measures to protect your information. However, no method of storage is 100% secure, and we cannot guarantee absolute protection.",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Your Rights",),
                  SizedBox(height: 8.h,),
                  Text(
                    "Depending on your location, you may have the right to:",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff637381),
                    ),
                  ),
                  PrivacyDescription(title: "Access, update, or delete your data.",),
                  PrivacyDescription(title: "Withdraw consent for data processing.",),
                  PrivacyDescription(title: "Disable notifications and data collection in settings.",),

                  SizedBox(height: 16.h,),
                  PrivacyTitle(title: "Changes to Privacy Policy",),
                  SizedBox(height: 8.h,),
                  Text(
                    "We may update this policy from time to time. Updates will be posted in the App with a revised “Last Updated” date.",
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

class PrivacyDescription extends StatelessWidget {
  final String title;
  const PrivacyDescription({
    super.key, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 0),
          child: Text('•  ', style: TextStyle(color: Color(0xff637381), fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: Text(
            title,
            style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff637381),
            ),
          ),
        ),
      ],
    );
  }
}

class PrivacyTitle extends StatelessWidget {
  final String title;
  const PrivacyTitle({
    super.key, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyle.style(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textColor,
      ),
    );
  }
}
