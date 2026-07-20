import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/profile/controller/notification_controller.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import 'package:flutter/cupertino.dart';
import '../../../util/text_style/app_text_style.dart';

class NotificationSettingsScreen extends StatelessWidget {
  static const String routeName = '/NotificationSettingsScreen';

   NotificationSettingsScreen({super.key});

  final NotificationController controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                  child: SvgPicture.asset(AppImages.plainArrow, height: 20.h, width: 20.w,)
              ),

              SizedBox(width: 12.w,),
              Text(
                "Notification Setting",
                style: AppTextStyle.style(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor,
                ),
              ),
            ],),
          ),
          SizedBox(height: 16.h,),
          Container(width: double.infinity, height: 1.h, color: Color(0xffF2F2F2),),
          SizedBox(height: 20.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Manage your alerts",
              style: AppTextStyle.style(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),
          ),
          SizedBox(height: 4.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Turn notifications on or off anytime",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff919EAB),
              ),
            ),
          ),
          SizedBox(height: 12.h,),
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(width: 1, color: Color(0xfff0f0f0))
            ),
            child: Padding(padding: EdgeInsets.all(16), child: Row(
              children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Push Notifications Enabled",
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: 4.h,),
                    Text(
                      "You’ll get updates and reminders from the app",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff919EAB),
                      ),
                    ),
                  ],
                )),
                SizedBox(width: 12.w,),
                Obx(() => CupertinoSwitch(
                  value: controller.pushNotification.value,
                  activeTrackColor: AppColors.primaryColor,
                  inactiveTrackColor: Color(0xfff2f2f2),
                  onChanged: (bool value) {
                    controller.toggleOgImage();
                  },
                ),)
              ],
            ),),
          ),
          SizedBox(height: 12.h,),
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(width: 1, color: Color(0xfff0f0f0))
            ),
            child: Padding(padding: EdgeInsets.all(16), child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  controller.pushNotification.value == true?
                  AppImages.notiCheck : AppImages.notiCross,
                  height: 16.h, width: 16.w,
                ),
                SizedBox(width: 8.w,),
                Text(
                  controller.pushNotification.value == true?
                  "Notifications enabled ✅" : "Notifications are off  ❌ ",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff919EAB),
                  ),
                ),
              ],
            ),)),
          ),

        ],
      )),
    );
  }
}
