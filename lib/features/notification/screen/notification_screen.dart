import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../../../util/text_style/app_text_style.dart';

class NotificationScreen extends StatelessWidget {
  static const routeName = '/notification';
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    List<Map<String, Object>> notifications = [
      {
        "title" : "AI Outfit Suggestion",
        "description" : "✨ “We’ve created 3 stylish looks tailored for tonight’s party. Check them out!”",
        "time" : "2 hours ago",
        "read" : false
      },
      {
        "title" : "AI Outfit Suggestion",
        "description" : "✨ “We’ve created 3 stylish looks tailored for tonight’s party. Check them out!”",
        "time" : "2 hours ago",
        "read" : false
      },
      {
        "title" : "System Update",
        "description" : "✨ “We’ve created 3 stylish looks tailored for tonight’s party. Check them out!”",
        "time" : "10 hours ago",
        "read" : true
      },
      {
        "title" : "Style Tip",
        "description" : "✨ “We’ve created 3 stylish looks tailored for tonight’s party. Check them out!”",
        "time" : "9 hours ago",
        "read" : true
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(AppImages.blackBack, height: 32.h, width: 32.w,),
                Text(
                  "Notifications",
                  style: AppTextStyle.style(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 32.h, width: 32.w,),
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xfff2f2f2),),
          SizedBox(height: 16.h,),
          Expanded(child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Recent",
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor,
                            ),
                          ),
                          SizedBox(width: 8.w,),
                          Container(
                            height: 18.h,
                            width: 18.w,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(9.r),
                            ),
                            child: Center(
                              child: Text(
                                "3",
                                style: AppTextStyle.style(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Text(
                        "Clear All",
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h,),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {

                      final dynamic value = notifications[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(AppImages.greenBell, height: 40.h, width: 40.w,),
                            SizedBox(width: 10.w,),
                            Expanded(child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      value['title'],
                                      style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textColor,
                                      ),
                                    ),
                                    Text(
                                      value['time'],
                                      style: AppTextStyle.style(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff262626),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4.h,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        value['description'],
                                        style: AppTextStyle.style(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff4a4a4a),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 5.w,),
                                    Container(
                                      height: 8.h,
                                      width: 8.w,
                                      decoration: BoxDecoration(
                                        color: value['read'] == false? AppColors.primaryColor : Colors.transparent,
                                        borderRadius: BorderRadius.circular(4.r),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 12.h,),
                                Container(width: double.infinity, height: 1.h, color: index == notifications.length - 1? Colors.transparent : Color(0xffEAEAEA),)
                              ],
                            ))

                          ],
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ))
        ],
      )),
    );
  }
}
