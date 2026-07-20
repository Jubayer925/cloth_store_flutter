

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../util/app_images/app_images.dart';

class AiChatContainerWidget extends StatelessWidget {

  final String text;
  const AiChatContainerWidget({super.key,required this.text});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(left: 20.w,right: 40.w,top: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(AppImages.aiChatOutfitIcon),
          SizedBox(width: 10.w,),

          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0XFFECEEF0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4.r),
                  topRight: Radius.circular(12.r),
                  bottomLeft: Radius.circular(12.r),
                  bottomRight: Radius.circular(12.r),
                ),


              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(text
                // child: Text('Hi there! I’m your AI stylist 🤖👗 Here to help you create amazing outfits. How would you like to start today?'
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}