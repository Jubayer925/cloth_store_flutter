import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/profile/screen/chanage_password_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/delete_account_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/edit_profile_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/favourite_item_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/notification_settings_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/order_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/privacy_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/trms_screen.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: 20.w,),
              Text(
                "Profile",
                style: AppTextStyle.style(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Container(height: 1.h, width: double.infinity,color: Color(0xffF2F2F2),),
          Expanded(child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 24.h,),
                ClipOval(child: Image.asset(AppImages.demoPhoto, height: 100.h, width: 100.w,)),
                SizedBox(height: 10.h,),
                Text(
                  "Jerome Bell",
                  style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                SizedBox(height: 2.h,),
                Text(
                  "jeromebell@gmail.com",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff4B5563)),
                ),
                SizedBox(height: 32.h,),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(OrderScreen.routeName);
                  },
                  icon: AppImages.blackOrder,
                  title: "Orders",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(FavouriteItemScreen.routeName);
                  },
                  icon: AppImages.profileProfile,
                  title: "Favourite Items",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(EditProfileScreen.routeName);
                  },
                  icon: AppImages.profileProfile,
                  title: "Edit Profile",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(NotificationSettingsScreen.routeName);
                  },
                  icon: AppImages.profileNoti,
                  title: "Notification Setting",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(ChangePasswordScreen.routeName);
                  },
                  icon: AppImages.lock,
                  title: "Password Change",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(TermsScreen.routeName);
                  },
                  icon: AppImages.document,
                  title: "Terms of Use",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(PrivacyScreen.routeName);
                  },
                  icon: AppImages.privacy,
                  title: "Privacy Policy",
                ),
                ProfileItems(
                  onTap: () {
                    Get.toNamed(DeleteAccountScreen.routeName);
                  },
                  icon: AppImages.delete,
                  title: "Delete Account",
                ),
                ProfileItems(
                  onTap: () {},
                  icon: AppImages.info,
                  title: "App Version",
                ),
                ProfileItems(
                  onTap: () {},
                  icon: AppImages.logout,
                  title: "Logout",
                  txtColor: Color(0xffFF4842),
                ),
                SizedBox(height: 20.h,),

              ],
            ),
          ))
        ],
      )),
    );
  }
}

class ProfileItems extends StatelessWidget {
  final dynamic icon;
  final String title;
  final VoidCallback onTap;
  final Color? txtColor;
  const ProfileItems({
    super.key,required this.icon, required this.title, required this.onTap, this.txtColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(width: 1, color: Color(0xffeaeaea))
          ),
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14), child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                SvgPicture.asset(icon, height: 20.h, width: 20.w,),
                  SizedBox(width: 12.w,),
                  Text(
                    title,
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: txtColor?? Color(0xff4B5563)),
                  ),
              ],),
              SvgPicture.asset(AppImages.profileRightArrow, height: 16.h, width: 16.w,),
            ],
          ),),
        ),
      ),
    );
  }
}
