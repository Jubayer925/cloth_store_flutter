import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';


class WeatherWidget extends StatelessWidget {
  final String temp;
  final String date;
  final String location;
  const WeatherWidget({
    super.key, required this.temp, required this.date, required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Container(
      width: double.infinity,
      height: 82.h,
      decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(width: 1, color: Color(0xffF0F0F0)),
          borderRadius: BorderRadius.circular(8)
      ),
      child: Stack(
        children: [
          SvgPicture.asset(AppImages.building, height: double.infinity, width: double.infinity,),
          Positioned(left: 0, right: 0, bottom: 0,top: 0, child: Padding(padding: EdgeInsets.all(16), child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    location,
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2f2f2f),
                    ),
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.calendar, height: 14.h, width: 14.w,),
                      SizedBox(width: 4.w,),
                      Text(
                        date,
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff757575),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Spacer(),
              Row(
                children: [
                  SvgPicture.asset(AppImages.sunIcon, height: 24.h, width: 24.w,),
                  SizedBox(width: 10.w,),
                  Text(
                    "$temp° F",
                    style: AppTextStyle.style(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                ],
              )
            ],
          ),),)
        ],
      ),
    ),);
  }
}

